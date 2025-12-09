-- liquibase formatted sql
-- changeset HALODB:1764329682608 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idap_substance_group_report_hitlist.sql
-- sqlcl_snapshot src/database/halodb/tables/idap_substance_group_report_hitlist.sql:null:d40f98d3f0cc0339149433bd2add8abf29501529:create

create global temporary table halodb.idap_substance_group_report_hitlist (
    adr       number,
    master_id number,
    revision  number,
    nsf       varchar2(1 char),
    entity_id number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
) on commit preserve rows
    parallel;

alter table halodb.idap_substance_group_report_hitlist
    add constraint idap_substance_group_report_hitlist_master_id_nn check ( master_id is not null ) enable;

alter table halodb.idap_substance_group_report_hitlist
    add constraint idap_substance_group_report_hitlist_revision_nn check ( revision is not null ) enable;

