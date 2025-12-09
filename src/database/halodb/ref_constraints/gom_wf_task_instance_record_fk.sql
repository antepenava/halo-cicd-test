alter table halodb.gom_wf_task_instance
    add constraint gom_wf_task_instance_record_fk
        foreign key ( wf_task_processrecordid,
                      process_record_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"e53eaef65a2f6474aa206faa92cdeeccd6c9e659","type":"REF_CONSTRAINT","name":"GOM_WF_TASK_INSTANCE_RECORD_FK","schemaName":"HALODB","sxml":""}