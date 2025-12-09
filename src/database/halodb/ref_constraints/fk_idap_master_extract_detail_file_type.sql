alter table halodb.idap_master_extract_detail
    add constraint fk_idap_master_extract_detail_file_type
        foreign key ( file_type )
            references halodb.idap_files_to_create_per_sg ( file_type )
        enable;


-- sqlcl_snapshot {"hash":"77b16467e1151a712775c86b92c3c100778eae42","type":"REF_CONSTRAINT","name":"FK_IDAP_MASTER_EXTRACT_DETAIL_FILE_TYPE","schemaName":"HALODB","sxml":""}