alter table halodb.gom_wf_task_actions
    add constraint gom_wf_task_actions_fk
        foreign key ( wf_task_id,
                      wf_id,
                      entity_id )
            references halodb.gom_wf_tasks ( wf_task_id,
                                             wf_id,
                                             entity_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"77770a1bb12223fffbadef0b3842562d079c7f1e","type":"REF_CONSTRAINT","name":"GOM_WF_TASK_ACTIONS_FK","schemaName":"HALODB","sxml":""}