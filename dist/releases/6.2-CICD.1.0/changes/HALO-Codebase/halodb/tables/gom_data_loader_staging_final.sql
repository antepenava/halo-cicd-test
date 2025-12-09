-- liquibase formatted sql
-- changeset HALODB:1764329647661 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_data_loader_staging_final.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_data_loader_staging_final.sql:null:4f6764908fc4326eef301eea55a77a2052439bf8:create

create table halodb.gom_data_loader_staging_final (
    id        number default halo.seq_gom_data_loader_staging_final_pk.nextval not null enable,
    loadid    number,
    action    varchar2(100 char),
    c001      number,
    c002      varchar2(4000 char),
    c003      varchar2(4000 char),
    c004      varchar2(4000 char),
    c005      varchar2(4000 char),
    c006      varchar2(4000 char),
    c007      varchar2(4000 char),
    c008      varchar2(4000 char),
    c009      varchar2(4000 char),
    c010      varchar2(4000 char),
    c011      clob,
    c012      clob,
    c013      clob,
    c014      clob,
    c015      clob,
    c016      clob,
    c017      clob,
    c018      clob,
    c019      clob,
    c020      clob,
    c021      clob,
    c022      clob,
    c023      clob,
    c024      clob,
    c025      clob,
    c026      clob,
    c027      clob,
    c028      clob,
    c029      clob,
    c030      clob,
    c031      clob,
    c032      clob,
    c033      varchar2(4000 char),
    c034      varchar2(4000 char),
    c035      varchar2(4000 char),
    c036      clob,
    c037      clob,
    c038      clob,
    c039      clob,
    c040      clob,
    entity_id number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

