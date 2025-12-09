create index halodb.idx_mpd_pi_misspelling_owner on
    halodb.mpd_pi_misspelling (
        owner_org_id
    );


-- sqlcl_snapshot {"hash":"1c3f1c1a9abd5459834a08e5d9dc4ecddc258017","type":"INDEX","name":"IDX_MPD_PI_MISSPELLING_OWNER","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_MISSPELLING_OWNER</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OWNER_ORG_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}