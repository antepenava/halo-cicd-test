-- liquibase formatted sql
-- changeset HALO:1764328964616 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_dev_distrib_country_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_dev_distrib_country_delete_log.sql:null:0d042fbf726e1fa89464a0979fad6922f31047cb:create

create or replace editionable synonym halo.gom_dev_distrib_country_delete_log for halodb.vw_gom_dev_distrib_country_delete_log;

