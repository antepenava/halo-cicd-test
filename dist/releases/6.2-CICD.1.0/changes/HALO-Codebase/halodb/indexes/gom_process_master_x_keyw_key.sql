-- liquibase formatted sql
-- changeset HALODB:1764329098250 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_x_keyw_key.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_x_keyw_key.sql:null:840318b9236566dc3f8924b0f6ecfba3d659b3c3:create

create index halodb.gom_process_master_x_keyw_key on
    halodb.gom_process_master_x_keywords (
        keyword
    );

