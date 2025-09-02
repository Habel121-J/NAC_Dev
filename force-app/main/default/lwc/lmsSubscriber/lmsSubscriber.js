import { LightningElement,wire } from 'lwc';
import {subscribe,MessageContext} from 'lightning/messageService';
import Communcation_Channel from  'salesforce/messageChanne/CommunicationChannel__c'

export default class LmsSubscriber extends LightningElement {

    @wire(MessageContext)
    messageContext

    subscription = null;
    receviedMessage  = ''

    connectedCallback(){
        if(!this.subscription){
            this.subscription = subscribe(this.messageContext, Communcation_Channel, (payload) => this.handleMessage(payload))

        }
    }

    handleMessage(payload){
        this.receviedMessage = payload.message;
    }
}