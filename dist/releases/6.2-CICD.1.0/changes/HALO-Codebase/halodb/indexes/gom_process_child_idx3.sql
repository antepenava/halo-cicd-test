-- liquibase formatted sql
-- changeset HALODB:1764329097455 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_child_idx3.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_child_idx3.sql:null:ea9d780d07d4670d42ea40ddaef702d455b01ef1:create

create index halodb.gom_process_child_idx3 on
    halodb.gom_process_child (
        page_id
    );

