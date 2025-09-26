import { LightningElement,wire } from 'lwc';
import getCons from '@salesforce/apex/GetAccountRelatedContacts.getAccCons'

const columns = [{label : 'Name', fieldName : 'Name', type : 'text', displayReadOnlyIcon : true, editable: false},
                 {label : 'Email', fieldName : 'Email', type : 'email', editable:true},
                 {label : 'Phone', fieldName : 'Phone', type : 'number', editable:true}]



export default class PaginationLwc extends LightningElement {

    columns = columns;
    currentPage = 1;
    totalPage
    conData = []
    paginatedData = []
    pageSize = 5;

    handleSave(event){
        console.log('event',event.detail.draftValues);
    }

    connectedCallback(){

        console.log('connectedcallback');
    }
    

    @wire(getCons)
    contacts({data,error}){  
        if(data){
            console.log('data-->',data);
            this.conData = data;
            this.totalPage = Math.ceil(data.length/this.pageSize);
            this.updatePagination();
        }else if(error){
            console.log('error fetching data==>',error);
        }
    }

    rowsSelected(event){
        console.log('selected rows',JSON.stringify(event.detail.selectedRows));
        
    }

    errorCallback(error, stack){
        console.log('error-->',error)
        console.log('stack-->',stack)
    }

    updatePagination(){
        const start  = (this.currentPage - 1) * this.pageSize;
        const end = start + this.pageSize;
        this.paginatedData  = this.conData.slice(start,end);
        
    }
       
    handleNext(){
        this.currentPage ++;
        this.updatePagination();


    }
    handlePrevious(){
        this.currentPage--
        this.updatePagination();



    }

    get isNextDisabled(){
        return this.currentPage ===this.totalPage;

    }

    get isPreviousDisabled(){

        return this.currentPage == 1;
    }
}