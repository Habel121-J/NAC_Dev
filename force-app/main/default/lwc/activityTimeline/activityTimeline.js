import { LightningElement,wire,api } from 'lwc';
import getAccCons from '@salesforce/apex/GetAccountRelatedContacts.getAccCons'
import fetchContacts from '@salesforce/apex/GetAccountRelatedContacts.fetchContacts'

export default class ActivityTimeline extends LightningElement {

    data;
    firstData;
    @api recordId;

    handleClick(event){

        this.firstData = !this.firstData;


    }



    @wire(getAccCons, {recordId : '$recordId'})
    wiredAccounts(data,error){
        if(data){



            this.data = data
            this.firstData = true;
            console.log('first wire', JSON.stringify(this.data))



        }else{

            console.log('errror',error)
        }

    }

    @wire(fetchContacts, {isBoolean : this.firstData})
    wiredContacts(data,error){

        if(data){

            console.log('secon wire --->',JSON.stringify(data));

        }else{

            console.log('second wire error',error)
        }
    }
    





}