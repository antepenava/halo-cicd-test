create index halodb.idx_mpd_sp_owner_org_fk on
    halodb.mpd_sp (
        owner_org_id
    );


-- sqlcl_snapshot {"hash":"d56925b04d0a9179a65f96e8053b18bcc9e957bc","type":"INDEX","name":"IDX_MPD_SP_OWNER_ORG_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_OWNER_ORG_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OWNER_ORG_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}