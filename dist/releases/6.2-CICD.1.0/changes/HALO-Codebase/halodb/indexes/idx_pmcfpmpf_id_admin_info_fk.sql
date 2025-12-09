-- liquibase formatted sql
-- changeset HALODB:1764329248991 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_pmcfpmpf_id_admin_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_pmcfpmpf_id_admin_info_fk.sql:null:f0c811f525d3df35fe19edbc12e17f9f93ab87b0:create

create index halodb.idx_pmcfpmpf_id_admin_info_fk on
    halodb.mir_pmcfpmpf_id (
        mir_admin_info_id
    );

