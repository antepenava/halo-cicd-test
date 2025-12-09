-- liquibase formatted sql
-- changeset HALODB:1764329267586 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_mpid_cd_med_prod_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_mpid_cd_med_prod_id_e.sql:null:262a03030ada5999c79a8f27d363bee3c2cf056c:create

create index halodb.idx_whodd_c_link_korea_mpid_cd_med_prod_id_e on
    halodb.whodd_c_link_korea_mpid_cd (
        med_prod_id,
        entity_id
    );

