-- liquibase formatted sql
-- changeset HALODB:1764329271239 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_seq_num2_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_seq_num2_ver_e.sql:null:d6940a479099cb83d73146be819b45c9641d25dd:create

create index halodb.idx_whodd_c_med_prod_seq_num2_ver_e on
    halodb.whodd_c_med_prod (
        seq_num2,
        whodd_c_version_id,
        entity_id
    );

