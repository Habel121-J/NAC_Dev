import { LightningElement, wire } from 'lwc';
import fetchMetadataNames from '@salesforce/apex/MetadataServiceHelper.fetchMetadataNames'
import fetchTableColumns from '@salesforce/apex/MetadataServiceHelper.fetchTableColumns'
import fetchMetadataRecords from '@salesforce/apex/MetadataServiceHelper.fetchMetadataRecords'

const colsToExclude = ['createdby', 'lastmodifiedby', 'namespaceprefix', 'systemmodstamp', 'isprotected', 'language', 'qualifiedapiname', 'id', 'masterlabel'];
export default class CustomMetadataEditor extends LightningElement {

    isComboDisabled = true;
    showTable = true;
    tableCols = []

    mdtNames;
    mdtRecords;
    mdtObj;
    data = []


    @wire(fetchMetadataNames)
    mdtObjects({ data, error }) {
        if (data) {
            let mdtObjects = data.map(ele => {
                return { label: ele.sObjectLabel, value: ele.sObjectName }
            })
            this.mdtNames = mdtObjects;
        } else if (error) {
            this.mdtNames = undefined;
        }
    }

    handleComboBoxChange() {
        let fields = []
        this.mdtObj = this.template.querySelector('lightning-combobox').value;
        fetchTableColumns({ mdtObj: this.mdtObj })
            .then(async result => {
                // fields = result.map(ele => ele.fieldName);
                let tempFields = await this.buildColums(result);
                fields = tempFields.map(ele => ele.fieldName)
                this.tableCols = tempFields;
                await this.loadTableData(fields, this.mdtObj)                               
            }).catch(error => {
                console.log('error-->', error);

            })
    }

    async buildColums(cols) {
        let colsToReturn = cols.map(ele => {
            ele.type = ele.type.toLowerCase() == ('string' || 'picklist') ? 'text' : ele.type.toLowerCase() == 'number' ? 'number' : ele.type.toLowerCase() == 'email' ? 'email' :
                       ele.type.toLowerCase() == 'date' ? date : ele.type.toLowerCase() == 'boolean' ? 'boolean' : ele.type;
            return { type: ele.type, label: ele.label, fieldName: ele.fieldName, editable : ele.isEditable};
        })

        colsToReturn = colsToReturn.filter(ele => !colsToExclude.includes(ele.fieldName.toLowerCase()));
        // console.log('table cols---',colsToReturn);        
        return colsToReturn
    }

    async loadTableData(fields, mdtObject) {
        fetchMetadataRecords({ fields: fields, metadataType: mdtObject })
            .then(result => {
               this.data = result;
            }).catch(error => {
                console.log('error fetching mdtRecords', error);

            })
    }



    connectedCallback() {
        this.isComboDisabled = false;

    }


    renderedCallback() {

        console.log('renderedcallBack')

    }

    errorCallback() {
        console.log('errorcallback');


    }
}