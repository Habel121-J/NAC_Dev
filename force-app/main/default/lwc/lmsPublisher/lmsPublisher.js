import { LightningElement,wire } from 'lwc';
import {MessageContext,publish} from '@lightning/messageService';
import Communication_Channel from 'salesforce/messageChannels/CommunicationChannel__c'

export default class LmsPublisher extends LightningElement {


    @wire(MessageContext)
    messsageContext;


    handleClick(event){
        const obj = this.template.querySelector('lightning-input').value;
        const payload = {message : obj};

        publish(this.messsageContext, Communication_Channel, payload);

    }

    

}