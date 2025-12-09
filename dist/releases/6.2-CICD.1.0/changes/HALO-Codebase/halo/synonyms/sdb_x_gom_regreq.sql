-- liquibase formatted sql
-- changeset HALO:1764329000606 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\sdb_x_gom_regreq.sql
-- sqlcl_snapshot src/database/halo/synonyms/sdb_x_gom_regreq.sql:null:be0987b9a75e4197149f64c9e648d2c87d56482c:create

create or replace editionable synonym halo.sdb_x_gom_regreq for halodb.vw_sdb_x_gom_regreq;

