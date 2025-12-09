-- liquibase formatted sql
-- changeset HALO:1764328989017 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_dev_ukab_cert_num_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_dev_ukab_cert_num_delete_log.sql:null:3a4e3067227c0f6371d6cbe3df3490715256148e:create

create or replace editionable synonym halo.mir_dev_ukab_cert_num_delete_log for halodb.vw_mir_dev_ukab_cert_num_delete_log;

