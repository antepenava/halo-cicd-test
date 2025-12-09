create index halodb.idx_mpd_mp_owner_org_id on
    halodb.mpd_mp (
        mah_org_id
    );


-- sqlcl_snapshot {"hash":"b288911d8a60d1bf75ac4c284a3067cad99aeb37","type":"INDEX","name":"IDX_MPD_MP_OWNER_ORG_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_OWNER_ORG_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MAH_ORG_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}