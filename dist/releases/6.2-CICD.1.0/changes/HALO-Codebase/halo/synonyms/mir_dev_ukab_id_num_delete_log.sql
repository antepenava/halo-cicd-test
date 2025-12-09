-- liquibase formatted sql
-- changeset HALO:1764328989149 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_dev_ukab_id_num_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_dev_ukab_id_num_delete_log.sql:null:cc6a2a22c10084db6d4be3bd469e106631f80422:create

create or replace editionable synonym halo.mir_dev_ukab_id_num_delete_log for halodb.vw_mir_dev_ukab_id_num_delete_log;

