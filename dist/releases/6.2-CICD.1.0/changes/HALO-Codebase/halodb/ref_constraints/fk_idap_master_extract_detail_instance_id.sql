-- liquibase formatted sql
-- changeset HALODB:1764329630408 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\fk_idap_master_extract_detail_instance_id.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/fk_idap_master_extract_detail_instance_id.sql:null:3308a268c72cd598db21888a11e0badfdbc54640:create

alter table halodb.idap_master_extract_detail
    add constraint fk_idap_master_extract_detail_instance_id
        foreign key ( instance_id )
            references halodb.idap_master_extract ( instance_id )
        enable;

