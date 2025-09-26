public virtual class BaseTriggerHandler {
    protected List<SObject> newRecords = Trigger.new;
    protected Map<Id,SObject> oldRecords = Trigger.oldMap;


    public class TriggerException extends Exception{
    }
    

   
    public void execute(){
        if(!Trigger.isExecuting){
            throw new TriggerException('Cannot be called outside of Trigger HandlerS');
        }
        switch on Trigger.operationType {
            when  BEFORE_INSERT{
                this.beforeInsert();
            }
            when BEFORE_UPDATE {
                this.beforeUpdate();
            }
            when AFTER_INSERT{
                this.afterInsert();
            }
            when AFTER_UPDATE{
                this.afterUpdate();
            } 
        }
    }

    
    protected virtual void beforeDelete(){

    }

    protected virtual void afterInsert(){

    }

    protected virtual void afterUpdate(){
        
    }

   
    protected virtual void beforeUpdate(){
        
    }


    protected virtual void beforeInsert(){


    } 

    

}