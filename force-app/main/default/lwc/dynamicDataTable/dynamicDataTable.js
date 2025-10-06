import { LightningElement } from 'lwc';
import fetchColumns from '@salesforce/apex/AccountTableHelper.fetchColumns'
import getAccountRecords from '@salesforce/apex/AccountTableHelper.getAccountRecords'

const successColor = 'slds-text-color_success'; 
const failure = 'slds-text-color_destructive'


const cols = [{label : 'Phone', type : 'text', fieldName : 'Phone',cellAttributes : {class : {fieldName : 'textColor'}}}]

export default class DynamicDataTable extends LightningElement {

    columns = [];
    data = [];


    connectedCallback(){
        this.loadTable();
    }

    async loadTable(){
        fetchColumns()
        .then(async result => {
            // console.log('result-->',result);    
            let updateCols =  await this.buildCols(result);        
            this.columns = updateCols;
            let fields =  result.map(cols => cols.fieldName);
                getAccountRecords({fieldNames : fields})
                .then(async records =>{
                    console.log('records--->'+JSON.stringify(records));
                    // this.data = records
                    let tempData = await this.buildData(records)
                    console.log('tempData-->',tempData);
                    this.data = tempData;

                    
                }).catch(error =>{
                    console.log('error fetching records',error);
                })
    }).catch(error => {
        console.log('error fetching columns ',error);
    })
    }

    async buildData(recordsToUpdate){
        let records  = recordsToUpdate.map(record => {
            if(record.Rating){
             return   record.Rating == 'Hot' ? {...record, textColor : successColor} : record.Rating == 'Warm' ? 
                {...record, textColor : failure} : {...record, textColor : 'slds-text-color_default'}
            }          
            return {...record}
           
        })
        
        return records;
    }

    async buildCols(result){
        let  modCols = result.map(ele =>{
            if(ele.label =='Rating') {
                 return {...ele, cellAttributes : {class : {fieldName : 'textColor'}} }
            }else{
                return {...ele}
            }
        })
        console.log('modifiedcols-->',JSON.stringify(modCols));
        return modCols;

        
    }


    

}