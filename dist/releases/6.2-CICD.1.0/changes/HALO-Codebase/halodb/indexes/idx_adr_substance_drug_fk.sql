-- liquibase formatted sql
-- changeset HALODB:1764329103530 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_substance_drug_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_substance_drug_fk.sql:null:eee4041d916654148d55fe456aeabd20dd783f7d:create

create index halodb.idx_adr_substance_drug_fk on
    halodb.gom_e2br3_g_k_2_3_r (
        product_id
    );

