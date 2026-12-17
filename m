Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC8D606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 13:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2zuX43aU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VhFn/d4F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArGPI7Bz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hcYQvUHhPVDczYludJVU6eGLBtNZX8hZG2Xeewlc1UI=; b=2zuX43aU9hpW6b5grTFkJHdR1j
	BMIAZJfZUV8fMJqpgCtC0uc0Ba413W1RAG9qMGncC8WInvgQfXJKACmrRbTJx+1QP/JQ6TlDxnz+W
	yCsVoI3MQjKIeL1Q5hUu9ox/g6jMfdBTs0xx29U/NT6b15qXdT/Po3yzOojpcn3L/o5WaOuD7n6+3
	OI56VVMokBfC5MfjHxzpcF3A7stt46Tf6snwrg+2073EYM4ZWEVyexDzSQL3MZRjKWoCq2IhBgtfz
	GgDmJ8PDeiiQkdL1R8oXPfYCbJnwvSQ3LGpcLGNH2x6VYblRSsqwHTNBBf1baLT58sX2ZiuVK48s1
	NVFn3WDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBWa-0000000Gs6u-32zF;
	Thu, 17 Dec 2026 13:28:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBWW-0000000Gs5J-0Vu3
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 13:27:59 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQa1b4090551
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:27:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JUpIebXPB3J+eMrR46gDmnxCwCOZA3PK5JgghiSAtoE=; b=VhFn/d4FbLDt1dCw
	Wp3uD9ytfok/fXDkXMdyP/EY5JjZtcCcvOIJQB75uMDK5KcSVugzZ3d7zA7TkwBI
	V9OSdnO08OPycyKQQyiZawfNTNu2syjiROEYeVvYu7EUPVrU7jIgkuOlTfuPIVL6
	//9BSHZONbYajsk8He4TpemNYQNIKxDT2cB/qLbTXAF3uiBcUmoAlrzf4Xl9Te5p
	h/9fNZ648RYTHAOZ2L3Nwd/8bdRIa/KV6+KUNMBk1a2Adac2MLQBDtwR6+fPRNky
	lHMQKTTFM+RYgwpmeHuIt1ieic4tQQpwWkz37ktivxrjnaJ/irs2q8VDqL0UXhgA
	tu95Vw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8t7f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:27:54 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso566867b3a.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 05:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514074; x=1798118874; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JUpIebXPB3J+eMrR46gDmnxCwCOZA3PK5JgghiSAtoE=;
        b=ArGPI7BzJ3Ctn8DAx0VGsmqr56hrzf9yIFJyxqDlZa2HPZZosZUdKBZ3Mt1nrNTT9F
         SZmBCMym5pDKURwD7HKk5k4yUhF3kNnO4CjJSHb8DGfxTiFXnPyHNTLd9xAluSXI40Cl
         6RKhJb1Dofoz6dGuJxQ2mZObyIeUjYeLDxYqaBYm4ZW9fx8MmZUkMwdSqgW9OxFhRvjr
         ZywZ4K5QUDfvphNcuSNOPr5C/7okzCDmBJRqxwNxamjT/+glz9OW/v6l3czVgTgdxUvJ
         72EqL94GHBE2wrSIHhCqDSCyyLThR9+1FsauCv8otIySAuh09zZpVpP8zPuKfYXSR30c
         +Cxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514074; x=1798118874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JUpIebXPB3J+eMrR46gDmnxCwCOZA3PK5JgghiSAtoE=;
        b=me7qDWM4Ncs9VufapXVj+uBGRXtPjnNLz0+DKJxFNgXDWRYaKoYDNo/kiQY1TVWXyH
         buZj44mpwEpux+KP1py/n4lO+OwEeUxjQmFsgefshnwrvKsHUX4DvPLGP9281PSyz7DF
         NLVjsH1nCG212zXAMIVr6R/fdrNxKz/2Rtsse42DBW1jlFB8D3eRQNQOPk3HRl1n1pwd
         twmIXmYT2RzC9VnBNRCenmK8VymA/8RqwV1CX3Uhik9P2/LmjhLhOoeTMi6VoX3VRSSG
         gi2OB539wbInFNnRMbHCNbKlX+R/T2Y2OKPZMGuw/9z68Uwjl3kj6Dtil3ZK6/37k00r
         ysWg==
X-Gm-Message-State: AB4q+uFb/16oTdLZXu8RjgFixAnRuAgPDaNbaoRve7vmNTA4upAYpFyN
	MDpU4qMfs3Gg04FweDmRQZNb4w9EeRVd/V/N2DyeCjPaeyqK/WiaDKBoYqi81EXRMeGDpQQ8cwM
	vN0/OZmf1Urv2XZlaVBIuaPqmzl3R6vgdUYl5p8I1WlYSBTiJ5VcIxeHlqjUY/CMUl+KX
X-Gm-Gg: AZFdTZegtAwd+zGLJWekqmTgNWj4Uixx+z+UuiMtDdu3eMQ6dllrMERIDr4ASP1dCBZ
	iiB4SkvtxXmhjBofRqoC87GUKOoaYEowjJvgXbmuISU94lO+ioG2HNbq8a/u/H/DgbBOOFJrHTR
	kLbaEcSo8LLFjK8SRJaxGTX6lEnO9DWPADnuOJq+pc23b/BGo5ozw8FgOoTrC060s98luvEEusq
	Pj2OhUM0FewfIUtWtA5HYVG/7+tIlN83Tx3JB5YMr7Lq4HgvlgOMiygtE7CJcdb0Z1nhaVcxzjR
	2piblSY+PFcO05/blp/F3EUT2brQDZgOOn0ewrKIv8H04+c+AFeXgOdgFnza1YO6Qel2DBe6GoG
	NhWat4GbndmgEFZcSrSOVBXtMLKzV1Fj/avZOnA9mT433i/sfj1vGNtbZTG0e0XKHk/qYu9E/h7
	lV7Km2tpO05Uq0
X-Received: by 2002:a05:6a00:1794:b0:8dd:a9c:d3ad with SMTP id d2e1a72fcca58-8f210617718mr1482906b3a.22.1797514073525;
        Thu, 17 Dec 2026 05:27:53 -0800 (PST)
X-Received: by 2002:a05:6a00:1794:b0:8dd:a9c:d3ad with SMTP id d2e1a72fcca58-8f210617718mr1482884b3a.22.1797514073011;
        Thu, 17 Dec 2026 05:27:53 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9176sm8285522b3a.33.2026.12.17.05.27.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:27:52 -0800 (PST)
Message-ID: <f4c701b5-0223-4a2a-ba96-c17eb3d72c0c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:57:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 06/10] phy: qualcomm: qmp-combo: Add v8 pre-emphasis
 table for Glymur
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-6-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275304@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275304@kernel.org>
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23e35b cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DcdidAxJ9b5bphO-np0A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: DJvij5mgPXnV27qGKbXygxHTJsZfN_kr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfXyypmrF3QqU65
 d/jnMF9755jSUaYc+x8C6P0Jl0wV7O/ej98lQeHX5oXYjrqsNNNeIJGqv58cp8fogrctvpodh5w
 KWV/WwbuIwUQMbRlNkA5YUBOzLV4NzU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX87Dlq2+IxbMw
 tnrVsaoL5n95nwVXqrfwBqpD1YoUSgg/M0WCML6tImBhlQJS6FnILnpK5Ve+M5vyF1F5ZpS+Fgk
 5gEXAeVnt+1kbwzEet3OO8AphooqSpU/JLhgG8mrbwUYeX5tRUJhqZz6RR8YD2eYd9glY+0W8JU
 pj1viYMNeQiTUzQVPkX+VdIggTonHcgmM6eSVGAhBG/txN5Ha9NN+ymUjnlU9GsgpFt9CK1q6Js
 R2oF+hB9dB7UV3WRFI29JwCkKBSylTyusKD0OqckZcESF1MwtV195Mc+rvFGmWTR8oD2fOnkEub
 z7qwNh/6Jp0LDr9a/x9INEsOrvLzxmbJ0VJ6Vqd7cDBRO4EL+CwJiXlpNbOzEzKBtQeULccrAQ0
 YBqGytLuW2bhFtTddFH2q+Cs57bEoRLvgi9xnzGAbAS11Cng2ZiOZcDnuYnNdZzeGcGi6PB30cE
 kh05i5QO9R9sHiTz3+Q==
X-Proofpoint-GUID: DJvij5mgPXnV27qGKbXygxHTJsZfN_kr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_052758_443917_FE7D0BCF 
X-CRM114-Status: GOOD (  13.67  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/17/2026 6:41 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qualcomm: commit message contradicts pre_emphasis_hbr_rbr
>    diff
> --
>
> commit fdf1152778bd4c4596eccb9ed0752e25995c36c5
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Add v8 pre-emphasis table for Glymur
>
> This commit adds qmp_dp_v8_pre_emphasis_hbr_rbr and wires it into
> glymur_usb3dpphy_cfg as the pre_emphasis_hbr_rbr table.
>
>> Without the correct v8 pre-emphasis table the following issues can occur:
>> - Link training failures or instability at higher rates (HBR2/HBR3)
>> - Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
>>    mode entry/exit
> [Severity: Low]
> Is this description accurate for what the patch actually changes?
>
> qmp_combo_configure_dp_swing() only uses cfg->pre_emphasis_hbr_rbr when
> dp_opts->link_rate <= 2700 (RBR and HBR).  HBR2 and HBR3 take the else
> branch and use cfg->pre_emphasis_hbr3_hbr2, which is unchanged here.
>
> qmp_combo_configure_dp_swing() also writes pre_emphasis_cfg only to
> QPHY_TX_TX_EMP_POST1_LVL on qmp->dp_tx and qmp->dp_tx2, without touching
> LFPS signaling timing or USB3+DP combo mode entry/exit registers.
Addressed in V8

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
