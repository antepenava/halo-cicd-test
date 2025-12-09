-- liquibase formatted sql
-- changeset HALODB:1764329097575 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_child_list_idx3.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_child_list_idx3.sql:null:a7151a4727b26953b73fc17d5e31e071d412a66a:create

create index halodb.gom_process_child_list_idx3 on
    halodb.gom_process_child_list (
        page_id
    );

