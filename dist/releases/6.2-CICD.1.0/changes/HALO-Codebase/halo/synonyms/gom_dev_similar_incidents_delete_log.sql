-- liquibase formatted sql
-- changeset HALO:1764328965219 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_dev_similar_incidents_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_dev_similar_incidents_delete_log.sql:null:2ee8af7b7e708f85bca3d199f5e29730ee4835b8:create

create or replace editionable synonym halo.gom_dev_similar_incidents_delete_log for halodb.vw_gom_dev_similar_incidents_delete_log;

