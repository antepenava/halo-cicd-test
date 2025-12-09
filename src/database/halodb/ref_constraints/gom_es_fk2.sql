alter table halodb.gom_es
    add constraint gom_es_fk2
        foreign key ( wf_task_instance_id )
            references halodb.gom_wf_task_instance ( wf_task_instance_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"cb46c6dbdf2216cae7bb170fe94be4344abac538","type":"REF_CONSTRAINT","name":"GOM_ES_FK2","schemaName":"HALODB","sxml":""}