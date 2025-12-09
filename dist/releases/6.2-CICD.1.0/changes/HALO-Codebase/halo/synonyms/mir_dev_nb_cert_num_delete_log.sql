-- liquibase formatted sql
-- changeset HALO:1764328988742 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_dev_nb_cert_num_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_dev_nb_cert_num_delete_log.sql:null:504eb258f8c640ceef96c5621f14ccf97ac5ecad:create

create or replace editionable synonym halo.mir_dev_nb_cert_num_delete_log for halodb.vw_mir_dev_nb_cert_num_delete_log;

