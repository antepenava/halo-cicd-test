alter table halodb.idap_master_extract_detail
    add constraint fk_idap_master_extract_detail_instance_id
        foreign key ( instance_id )
            references halodb.idap_master_extract ( instance_id )
        enable;


-- sqlcl_snapshot {"hash":"3308a268c72cd598db21888a11e0badfdbc54640","type":"REF_CONSTRAINT","name":"FK_IDAP_MASTER_EXTRACT_DETAIL_INSTANCE_ID","schemaName":"HALODB","sxml":""}