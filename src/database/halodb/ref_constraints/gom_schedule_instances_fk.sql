alter table halodb.gom_schedule_instances
    add constraint gom_schedule_instances_fk
        foreign key ( schedule_instance_task_inst_id )
            references halodb.gom_wf_task_instance ( wf_task_instance_id )
        enable;


-- sqlcl_snapshot {"hash":"947021ac9d1cb422e42afe68ed5f723db190dd3b","type":"REF_CONSTRAINT","name":"GOM_SCHEDULE_INSTANCES_FK","schemaName":"HALODB","sxml":""}