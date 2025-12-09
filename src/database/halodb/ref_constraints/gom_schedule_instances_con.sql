alter table halodb.gom_schedule_instances
    add constraint gom_schedule_instances_con
        foreign key ( schedule_id )
            references halodb.gom_schedule ( schedule_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"b4b850c133a62920a96751835d04a6742d045ec6","type":"REF_CONSTRAINT","name":"GOM_SCHEDULE_INSTANCES_CON","schemaName":"HALODB","sxml":""}