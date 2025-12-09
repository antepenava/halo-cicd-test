alter table halodb.gom_wf_tasks
    add constraint gom_wf_tasks_fk
        foreign key ( wf_id,
                      entity_id )
            references halodb.gom_wf ( wf_id,
                                       entity_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"89821b062ed58653a0ad86a8e71990611e7a3308","type":"REF_CONSTRAINT","name":"GOM_WF_TASKS_FK","schemaName":"HALODB","sxml":""}