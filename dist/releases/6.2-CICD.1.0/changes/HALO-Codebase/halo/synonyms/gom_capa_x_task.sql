-- liquibase formatted sql
-- changeset HALO:1764328962956 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_capa_x_task.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_capa_x_task.sql:null:455d476ed8f2c331ae7ebc8e12f32a19114099e6:create

create or replace editionable synonym halo.gom_capa_x_task for halodb.vw_gom_capa_x_task;

