-- liquibase formatted sql
-- changeset HALO:1764328960698 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_ct_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_ct_delete_log.sql:null:efaef3528b1567683af44d994351bd7a5265d069:create

create or replace editionable synonym halo.gmdn_ct_delete_log for halodb.vw_gmdn_ct_delete_log;

