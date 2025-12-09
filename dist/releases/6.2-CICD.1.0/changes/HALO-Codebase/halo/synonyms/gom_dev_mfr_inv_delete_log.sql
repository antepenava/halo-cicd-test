-- liquibase formatted sql
-- changeset HALO:1764328964850 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_dev_mfr_inv_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_dev_mfr_inv_delete_log.sql:null:64180ef36836661b7bc5821c76aba5d44d0e2cfb:create

create or replace editionable synonym halo.gom_dev_mfr_inv_delete_log for halodb.vw_gom_dev_mfr_inv_delete_log;

