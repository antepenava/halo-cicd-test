-- liquibase formatted sql
-- changeset HALODB:1764329097877 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_x.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_x.sql:null:b910f4d7f45a971715dc48e0cb46eb230ab26add:create

create unique index halodb.gom_process_master_x on
    halodb.gom_process_master_x_keywords (
        master_id,
        keyword,
        context
    );

