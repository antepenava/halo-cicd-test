-- liquibase formatted sql
-- changeset HALODB:1764329630351 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\fk_idap_master_extract_detail_file_type.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/fk_idap_master_extract_detail_file_type.sql:null:77b16467e1151a712775c86b92c3c100778eae42:create

alter table halodb.idap_master_extract_detail
    add constraint fk_idap_master_extract_detail_file_type
        foreign key ( file_type )
            references halodb.idap_files_to_create_per_sg ( file_type )
        enable;

