-- liquibase formatted sql
-- changeset HALODB:1764329253328 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_clas_drn_sn12_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_clas_drn_sn12_ver_e.sql:null:583f9986f3103dd461e2d3ed489ba174f82ceddc:create

create index halodb.idx_whodd_b_atc_clas_drn_sn12_ver_e on
    halodb.whodd_b_atc_classification (
        drug_record_number,
        seq_num1,
        seq_num2,
        whodd_b_version_id,
        entity_id
    );

