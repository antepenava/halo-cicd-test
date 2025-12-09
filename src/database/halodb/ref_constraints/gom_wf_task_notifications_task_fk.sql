alter table halodb.gom_wf_task_notifications
    add constraint gom_wf_task_notifications_task_fk
        foreign key ( wf_task_id,
                      wf_id,
                      entity_id )
            references halodb.gom_wf_tasks ( wf_task_id,
                                             wf_id,
                                             entity_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"86d993eaead2e35827433374a3034241961a710b","type":"REF_CONSTRAINT","name":"GOM_WF_TASK_NOTIFICATIONS_TASK_FK","schemaName":"HALODB","sxml":""}