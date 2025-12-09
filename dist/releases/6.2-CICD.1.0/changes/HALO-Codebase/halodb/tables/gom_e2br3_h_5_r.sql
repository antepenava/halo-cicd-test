-- liquibase formatted sql
-- changeset HALODB:1764329660382 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_h_5_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_h_5_r.sql:null:33988b12e2181deb820d769942de84c5a5ffeb98:create

create table halodb.gom_e2br3_h_5_r (
    id                                 number default halo.gom_e2br3_h_5_r_seq.nextval,
    master_id                          number,
    h_5_r_1a                           clob,
    h_5_r_1b                           varchar2(3 char),
    revision                           number,
    seq_num                            number,
    h_5_r_1a_narrative                 clob,
    h_5_r_1a_sender_comment            clob,
    h_5_r_1a_reporter_comment          clob,
    last_modified_date                 timestamp(6) default current_timestamp not null enable,
    entity_id                          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    additional_comment_narrative       clob,
    additional_comment_narrative_local clob
);

create unique index halodb.idx_adr_reporter_comments_pk on
    halodb.gom_e2br3_h_5_r (
        id
    );

alter table halodb.gom_e2br3_h_5_r
    add constraint adr_reporter_comments_pk
        primary key ( id )
            using index halodb.idx_adr_reporter_comments_pk enable;

alter table halodb.gom_e2br3_h_5_r
    add constraint cns_gom_e2br3_h_5_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_h_5_r
    add constraint cns_gom_e2br3_h_5_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_h_5_r
    add constraint gom_e2br3_h_5_r_id_nn check ( id is not null ) enable;

