-- liquibase formatted sql
-- changeset HALO:1764328988877 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_dev_nb_id_num_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_dev_nb_id_num_delete_log.sql:null:b8fe6cdc3fa36598beef3c413256078fcc443fcf:create

create or replace editionable synonym halo.mir_dev_nb_id_num_delete_log for halodb.vw_mir_dev_nb_id_num_delete_log;

