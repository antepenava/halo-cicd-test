-- liquibase formatted sql
-- changeset HALODB:1764329096618 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_master_child_list_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_master_child_list_entity_id.sql:null:326ec83eabb0013c19ff90dc4f31ed6c495bfac4:create

create index halodb.gom_master_child_list_entity_id on
    halodb.gom_process_child_list (
        entity_id
    );

