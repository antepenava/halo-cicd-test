-- liquibase formatted sql
-- changeset HALO:1764328964696 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_dev_mfr_inv.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_dev_mfr_inv.sql:null:198b90b45b28d0fd5c695483c0bbe94cf759f93b:create

create or replace editionable synonym halo.gom_dev_mfr_inv for halodb.vw_gom_dev_mfr_inv;

