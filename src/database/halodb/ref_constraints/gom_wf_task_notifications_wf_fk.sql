alter table halodb.gom_wf_task_notifications
    add constraint gom_wf_task_notifications_wf_fk
        foreign key ( wf_id,
                      entity_id )
            references halodb.gom_wf ( wf_id,
                                       entity_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"87e0872eee400c5fee2480ef2c8b4faf9f26253d","type":"REF_CONSTRAINT","name":"GOM_WF_TASK_NOTIFICATIONS_WF_FK","schemaName":"HALODB","sxml":""}