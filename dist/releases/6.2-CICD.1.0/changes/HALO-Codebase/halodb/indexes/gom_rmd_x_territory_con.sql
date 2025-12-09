-- liquibase formatted sql
-- changeset HALODB:1764329098639 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_rmd_x_territory_con.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_rmd_x_territory_con.sql:null:eadc17989333e6dd7cfb657ed2cada5041690d62:create

create unique index halodb.gom_rmd_x_territory_con on
    halodb.gom_rmd_x_territory (
        rxt_rmdid,
        rxt_territoryid,
        rmd_revision,
        entity_id
    );

