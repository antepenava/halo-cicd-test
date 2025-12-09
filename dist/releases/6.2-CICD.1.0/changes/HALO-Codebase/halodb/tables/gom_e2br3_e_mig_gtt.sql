-- liquibase formatted sql
-- changeset HALODB:1764329656823 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_e_mig_gtt.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_e_mig_gtt.sql:null:cc8083e4baa39172574189f18e443711f9639b87:create

create global temporary table halodb.gom_e2br3_e_mig_gtt (
    event_id               number default null not null enable,
    master_id              number not null enable,
    revision               number not null enable,
    e_i_2_1b               number,
    g_k_9_i_3_1a           number,
    g_k_9_i_3_1b           varchar2(250 char),
    g_k_9_i_3_2a           number,
    g_k_9_i_3_2b           varchar2(250 char),
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_e2br3_e_mig_gtt_id number default halo.seq_gom_e2br3_e_mig_gtt_pk.nextval not null enable
) on commit preserve rows
    parallel;

alter table halodb.gom_e2br3_e_mig_gtt
    add constraint cns_gom_e2br3_e_mig_gtt_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_e_mig_gtt
    add constraint cns_gom_e2br3_e_mig_gtt_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_e_mig_gtt add primary key ( event_id ) enable;

