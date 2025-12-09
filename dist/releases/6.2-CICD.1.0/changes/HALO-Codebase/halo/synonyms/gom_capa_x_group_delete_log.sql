-- liquibase formatted sql
-- changeset HALO:1764328962883 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_capa_x_group_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_capa_x_group_delete_log.sql:null:62b7e1660da47984f4a91899219a8ac087be07ee:create

create or replace editionable synonym halo.gom_capa_x_group_delete_log for halodb.vw_gom_capa_x_group_delete_log;

