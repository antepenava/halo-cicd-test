-- liquibase formatted sql
-- changeset HALODB:1764329660145 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_h_3_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_h_3_r.sql:null:58b8056fbfc5264df667727bca19abb9601d6bdd:create

create table halodb.gom_e2br3_h_3_r (
    id                 number default halo.gom_e2br3_h_3_r_seq.nextval,
    master_id          number,
    h_3_r_1a           varchar2(4 char),
    h_3_r_1b           number(8, 0),
    revision           number,
    seq_num            number,
    h_3_r_1b_pt_code   number,
    h_3_r_1b_llt_code  number,
    h_3_r_1b_hlt_code  number,
    h_3_r_1b_hlgt_code number,
    h_3_r_1b_soc_code  number,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_adr_sender_diagnosis_pk on
    halodb.gom_e2br3_h_3_r (
        id
    );

alter table halodb.gom_e2br3_h_3_r
    add constraint adr_sender_diagnosis_pk
        primary key ( id )
            using index halodb.idx_adr_sender_diagnosis_pk enable;

alter table halodb.gom_e2br3_h_3_r
    add constraint cns_gom_e2br3_h_3_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_h_3_r
    add constraint cns_gom_e2br3_h_3_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_h_3_r
    add constraint gom_e2br3_h_3_r_id_nn check ( id is not null ) enable;

