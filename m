Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D759E606A333
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 10:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eRe0nKCA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C++L2Uoq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eMiTiLQg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hW6niclgO5G/qm8Bu4kDWY+iNm3VH7OC9vmfXS+NWRM=; b=eRe0nKCAQzjHf79WiEoexUOepk
	voKu0I1jy1bEPkGgG7pd9d8omjjfb4/wP2Xmh1QZumkgUbQZHRHOS/s2bcm4UtHALeR/f9z8I9ZOk
	R4s80K5mltvjXlxa5vHNRdEjxJ09QWxQfv2HXvu+2pSVh7nI1xG76gujTZe9Lwv7fAiObf7FwuEgp
	uSHwYT3MaTxp06mD0H7L2dHQrfheECn4GjaYUFAav9HiawEt681zA9mqvKZ7WxaexA1VvXLa+qrwt
	XpWlcm39oIW/Vzs5jFq6M0wv2Vbo9Pd6nDV6SgnX7ThKJXqqw8ZLZmnj32r2PWpHIuwKemxwKwX4a
	l5gQ24LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Bp-0000000EBmj-2B5w;
	Thu, 03 Dec 2026 10:37:25 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Bn-0000000EBlz-0bSL
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 10:37:24 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG8dt3965853
	for <linux-phy@lists.infradead.org>; Thu, 3 Dec 2026 10:37:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=; b=C++L2UoqUDjIziyi
	9MmdcN/aUex6FDUNXSb1EEweRB34J5U93AxKF0t3ilaL+ywmRv0LgFLjZ71MHCVr
	Z9cPueTdDQyKwHm0IwBaRE8ZY20kLn5aX+I9Oqe+xPAZd8DfMaLSsEd9PGDzrlG4
	ZxSiTYlgTwvpX0/EVZ1y4nzr0kwepSqRUOYpR0OlKFTnDvCG0AGx0Vano3qtLzJ4
	t/dmg0NJs+mVgsvXf5OgmISUZE/Q55FAlNundSpU1bcXQkzasDQL4FooTIz8BoNJ
	kJo4mem9P5dMGNH1H22lvA54mvg4MVMPDDLrjibqvIq6sBRkbZTqAEH5P/y2+cl3
	vwmXyw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395h1k7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 10:37:22 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a05b68f851so711522b3a.1
        for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 02:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294242; x=1796899042; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=;
        b=eMiTiLQgXo6KDlFLz1GcO9B3aGRWgF6InGXCco3RQ1BEtgi9Fion15Hp2NuXXelSMc
         39Uxr/wBOICqkp1I8+UDQt34qOV3IgC+ngW4nlsOyHc8bhrNm52h4qQEocgU2AgDWcoQ
         9iesrCeY6zGxhaqyaeYBd8kAmyrjQyEx4aksBc17yMMiuVuwzlCVkgM1LQjzka0HlKuk
         AE8uaejaK0WVmWxB7oQUcpmaBNljAN1ldLyUmXfHHWN5kVorA+fbdCtnf7EN5CYU9BsR
         xkoxTbDDwVbN9ianrvN6+lr7yUyhuNS1FAMQcHWkxYcPqHsrtTgUHmjf9c5NhctjNNXC
         vZdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294242; x=1796899042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=;
        b=aIHfyYa6+W3vHnbPFJpwLC40JrZlRD3QiSER0OG0TLxvGlnPc672csHB69riq/ShZc
         N4szHMv/I91ELge8KNUfwu1/J7Mg4vOHAnT16v47syOsoRRvHHhQ0y1r8HH98X019hGB
         lCBY6H1Dem4PaKaEovu9Nim5KDik8lqrR0r+dioDPf7Go1jrCXlxa0X/FyBKaQy+2Qi5
         Tku3Hd2bRYnTRWFPi6l+o5MK793B+r0wloljTB6uSZjelDnw64DENcfviRt3t7MFxWBj
         ivgjLqBTX4it66GMhzRd9xEGDnHL8Ei+LPwob8LjA3gxVb4eDY6JpVMnmMpYTYhJ/Uyo
         fFDA==
X-Forwarded-Encrypted: i=1; AL+hErE+Pzzs4PvEDpaHh1VbXVgjrDLbnorkpuoJmynx27om63Bgqw8XCpspFXxcP17kkDJVBHrIIREL5X0=@lists.infradead.org
X-Gm-Message-State: APuU4Z9bqbPIjS4Kr2vgGAalI3AUCRVieewweF5pOFl7wIGzqTsdp3ZL
	cUOLc29V4fEZgAr3q+puPYPszURQ5kF8KBUm6cv6umhVavUA5759vQQU+q4y9FPQ3HbJoJcGX3K
	zE1zUK1YQ4QXFGj0Z5vpdwlZ6Zj2kS0ggWMq8RUsYbiH92XIAwT3R0EFoaWJj4sKnDoqT
X-Gm-Gg: AZFdTZfxffnzYiiaE9KbCnRJ+SmENkp3XgF52DrjobqtudBDkfl91sA3YGtwlHWVbSS
	kxOAMNvTeWqBWj3B+z0OBwwY4X979DBJ+OZ4eFM7SJQVEFYNqnm1IInvppimYTxw8jV+TPUD7Xp
	b6o5uO/HEjLlhmrX7mTfrRNPKnPRb8Wy7cLCoT95RDPTCKBOXPWaJp2B6vEUyC6CQPBHky062nt
	BOT+qHsgJtFvQ9SC+XduppNpvNoITzdyE7EBY42gz4ZkW5OSM4zzokzU+ZHNRWOXjeNT8Ft7znR
	nNY6Cs4qWHZPEof9v2W835z1/yPA/so+eO5vX0FyQH4zABVRo8XMWsspQyJEEjTv2o31+zZXWRt
	UAi314tMid9cdGzo/EFZp2YQwHJNr/BhC0ZFkGMa8s/S7QDo5V7XLvxqUtZJjgJu0/6QPwfJMZJ
	Db
X-Received: by 2002:aa7:9062:0:b0:878:3704:e0f6 with SMTP id d2e1a72fcca58-8dccc21871emr1082997b3a.28.1796294241957;
        Thu, 03 Dec 2026 02:37:21 -0800 (PST)
X-Received: by 2002:aa7:9062:0:b0:878:3704:e0f6 with SMTP id d2e1a72fcca58-8dccc21871emr1082983b3a.28.1796294241484;
        Thu, 03 Dec 2026 02:37:21 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:37:21 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:15 +0530
Subject: [PATCH v4 05/10] drm/msm/dpu: Add missing INTF_9/INTF_10
 interrupts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=3056;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=tNJZcT1SgyiVCTR5tI3Rgit0As7OaoMsLm8aGW6FkJY=;
 b=Taq31LEVnuMWz1Zdg5EfweO7kzePefDmR5XxjThVSfefaYdttdL+aIXKwA5jk+KkBrFzj7lt2
 CntNwwty/0LBW2tOm03bkI3l6NPOw0H9lm30BMLCe8WRC/YenzzhJaI
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b114662 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX3YvgCUbD4s3v
 h0M1iSs8b6TXuPfLus1hgxGw4VxONJxNzvQgVWKuL+Nf8kUGN5jzG0/nGpWYmrkaGy7h1PPOsfd
 YpJBZuuV1HMZAmLhpc6W0xvL/8IEGm69fW7TNmxjQS9A67voVSJZiobxfin5kUT+rspf+ud0NbC
 w3i7YxfTol4/GGSjy+4W+bhQAgCiUfJKBT+ES0zCoRcp3yKJSeTcUY1RDGQRgS8zIVyXUQ4+iui
 1eoizR/UsKU/Uy66QrSFEaB4SikMxUY1npK7qRqVGp4+mOT/NUnQmkft2B/f5B6ZCXpt4ApKdV1
 oBO4nvNAleyLKVluw1QfD4m4WyFg2kk0feQCT7ueJmMdUIkT3hTbaPHPwt67IguG8Mjr4cJ029J
 41hP4yHKDxOP9CXKiEsub1V9Lr8wob7WHuVPl4oCN4Sn5E1Hpn2gObu0VWeSVKp4Lm9g0b8j7md
 WXCh+64ZChaj8hzXFEQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX60MqTjoyVc4b
 mhUxVKbn15gSoOFdMqCbP0wUdMXbTbHYqUr121CQMcHVWgGs8sqzp1/tt0JizAvraVnJhbdmkH7
 CXwWturlU/vm9PBn/8iJwOmL5R+1IYk=
X-Proofpoint-ORIG-GUID: dXn3PBfilSWktW9i-8mBRHdSTh1oMxIN
X-Proofpoint-GUID: dXn3PBfilSWktW9i-8mBRHdSTh1oMxIN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_023723_225703_3BCB4BFB 
X-CRM114-Status: GOOD (  12.86  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tm9yZCByZXF1aXJlcyBJTlRGXzkgYW5kIElOVEZfMTAuIEhvd2V2ZXIsIGVudW0gZHB1X2h3X2lu
dHJfcmVnIHJlbGllcwpvbiBhbGwgTURQX0lOVEZuX0lOVFIgZW50cmllcyBiZWluZyBzZXF1ZW50
aWFsIOKAlCBNRFBfSU5URm5fSU5UUigpIG1hY3JvCmNvbXB1dGVzIHRoZSBpbnRlcnJ1cHQgaW5k
ZXggYXMgTURQX0lOVEYwX0lOVFIgKyAoaW50ZiAtIElOVEZfMCkuCkFwcGVuZGluZyBJTlRGXzkg
YW5kIElOVEZfMTAgYWZ0ZXIgdGhlIHRlYXIgZW50cmllcyB3b3VsZCBicmVhayB0aGlzCmFzc3Vt
cHRpb24sIGNhdXNpbmcgRFNJIHRlYXIgaW50ZXJydXB0cyBvbiBleGlzdGluZyBwbGF0Zm9ybXMg
dG8gbWFwIHRvCndyb25nIGludGVycnVwdCByZWdpc3RlcnMuCgpGaXggdGhpcyBieSBpbnNlcnRp
bmcgTURQX0lOVEY5X0lOVFIgYW5kIE1EUF9JTlRGMTBfSU5UUiBiZWZvcmUKTURQX0lOVEYxX1RF
QVJfSU5UUiBhbmQgTURQX0lOVEYyX1RFQVJfSU5UUiwga2VlcGluZyB0aGUgc2VxdWVudGlhbApi
bG9jayBpbnRhY3QuIEFkZCB0aGUgY29ycmVzcG9uZGluZyByZWdpc3RlciBlbnRyaWVzIHRvCmRw
dV9pbnRyX3NldF83eHh4IGFuZCBkcHVfaW50cl9zZXRfMTN4eC4KClNpZ25lZC1vZmYtYnk6IE1h
aGFkZXZhbiBQIDxtYWhhZGV2YW4ucEBvc3MucXVhbGNvbW0uY29tPgpTaWduZWQtb2ZmLWJ5OiBO
YWJpZ2UgQWFsYSA8bmFiaWdlLmFhbGFAb3NzLnF1YWxjb21tLmNvbT4KLS0tCiBkcml2ZXJzL2dw
dS9kcm0vbXNtL2Rpc3AvZHB1MS9kcHVfaHdfaW50ZXJydXB0cy5jIHwgMjAgKysrKysrKysrKysr
KysrKysrKysKIGRyaXZlcnMvZ3B1L2RybS9tc20vZGlzcC9kcHUxL2RwdV9od19pbnRlcnJ1cHRz
LmggfCAgMiArKwogZHJpdmVycy9ncHUvZHJtL21zbS9kaXNwL2RwdTEvZHB1X2h3X21kc3MuaCAg
ICAgICB8ICAyICsrCiAzIGZpbGVzIGNoYW5nZWQsIDI0IGluc2VydGlvbnMoKykKCmRpZmYgLS1n
aXQgYS9kcml2ZXJzL2dwdS9kcm0vbXNtL2Rpc3AvZHB1MS9kcHVfaHdfaW50ZXJydXB0cy5jIGIv
ZHJpdmVycy9ncHUvZHJtL21zbS9kaXNwL2RwdTEvZHB1X2h3X2ludGVycnVwdHMuYwppbmRleCA1
YjdjZDUyNDFmNDUuLmM5YzI5N2NhMDgwYyAxMDA2NDQKLS0tIGEvZHJpdmVycy9ncHUvZHJtL21z
bS9kaXNwL2RwdTEvZHB1X2h3X2ludGVycnVwdHMuYworKysgYi9kcml2ZXJzL2dwdS9kcm0vbXNt
L2Rpc3AvZHB1MS9kcHVfaHdfaW50ZXJydXB0cy5jCkBAIC0yMDYsNiArMjA2LDE2IEBAIHN0YXRp
YyBjb25zdCBzdHJ1Y3QgZHB1X2ludHJfcmVnIGRwdV9pbnRyX3NldF83eHh4W10gPSB7CiAJCU1E
UF9JTlRGX1JFVl83eHh4X0lOVFJfRU4oOCksCiAJCU1EUF9JTlRGX1JFVl83eHh4X0lOVFJfU1RB
VFVTKDgpCiAJfSwKKwlbTURQX0lOVEY5X0lOVFJdID0geworCQlNRFBfSU5URl9SRVZfN3h4eF9J
TlRSX0NMRUFSKDkpLAorCQlNRFBfSU5URl9SRVZfN3h4eF9JTlRSX0VOKDkpLAorCQlNRFBfSU5U
Rl9SRVZfN3h4eF9JTlRSX1NUQVRVUyg5KQorCX0sCisJW01EUF9JTlRGMTBfSU5UUl0gPSB7CisJ
CU1EUF9JTlRGX1JFVl83eHh4X0lOVFJfQ0xFQVIoMTApLAorCQlNRFBfSU5URl9SRVZfN3h4eF9J
TlRSX0VOKDEwKSwKKwkJTURQX0lOVEZfUkVWXzd4eHhfSU5UUl9TVEFUVVMoMTApCisJfSwKIH07
CiAKIC8qCkBAIC0yODIsNiArMjkyLDE2IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZHB1X2ludHJf
cmVnIGRwdV9pbnRyX3NldF8xM3h4W10gPSB7CiAJCU1EUF9JTlRGX1JFVl8xM3h4X0lOVFJfRU4o
OCksCiAJCU1EUF9JTlRGX1JFVl8xM3h4X0lOVFJfU1RBVFVTKDgpCiAJfSwKKwlbTURQX0lOVEY5
X0lOVFJdID0geworCQlNRFBfSU5URl9SRVZfMTN4eF9JTlRSX0NMRUFSKDkpLAorCQlNRFBfSU5U
Rl9SRVZfMTN4eF9JTlRSX0VOKDkpLAorCQlNRFBfSU5URl9SRVZfMTN4eF9JTlRSX1NUQVRVUyg5
KQorCX0sCisJW01EUF9JTlRGMTBfSU5UUl0gPSB7CisJCU1EUF9JTlRGX1JFVl8xM3h4X0lOVFJf
Q0xFQVIoMTApLAorCQlNRFBfSU5URl9SRVZfMTN4eF9JTlRSX0VOKDEwKSwKKwkJTURQX0lOVEZf
UkVWXzEzeHhfSU5UUl9TVEFUVVMoMTApCisJfSwKIH07CiAKICNkZWZpbmUgRFBVX0lSUV9NQVNL
KGlycV9pZHgpCShCSVQoRFBVX0lSUV9CSVQoaXJxX2lkeCkpKQpkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9ncHUvZHJtL21zbS9kaXNwL2RwdTEvZHB1X2h3X2ludGVycnVwdHMuaCBiL2RyaXZlcnMvZ3B1
L2RybS9tc20vZGlzcC9kcHUxL2RwdV9od19pbnRlcnJ1cHRzLmgKaW5kZXggMTQyMzU4YTEwNWM1
Li43YjhhMDRmOGQyMDkgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvZ3B1L2RybS9tc20vZGlzcC9kcHUx
L2RwdV9od19pbnRlcnJ1cHRzLmgKKysrIGIvZHJpdmVycy9ncHUvZHJtL21zbS9kaXNwL2RwdTEv
ZHB1X2h3X2ludGVycnVwdHMuaApAQCAtMjcsNiArMjcsOCBAQCBlbnVtIGRwdV9od19pbnRyX3Jl
ZyB7CiAJTURQX0lOVEY2X0lOVFIsCiAJTURQX0lOVEY3X0lOVFIsCiAJTURQX0lOVEY4X0lOVFIs
CisJTURQX0lOVEY5X0lOVFIsCisJTURQX0lOVEYxMF9JTlRSLAogCU1EUF9JTlRGMV9URUFSX0lO
VFIsCiAJTURQX0lOVEYyX1RFQVJfSU5UUiwKIAlNRFBfQUQ0XzBfSU5UUiwKZGlmZiAtLWdpdCBh
L2RyaXZlcnMvZ3B1L2RybS9tc20vZGlzcC9kcHUxL2RwdV9od19tZHNzLmggYi9kcml2ZXJzL2dw
dS9kcm0vbXNtL2Rpc3AvZHB1MS9kcHVfaHdfbWRzcy5oCmluZGV4IDBlNjViZjVkZGM0YS4uN2Vj
Y2I0ZDJjNjVlIDEwMDY0NAotLS0gYS9kcml2ZXJzL2dwdS9kcm0vbXNtL2Rpc3AvZHB1MS9kcHVf
aHdfbWRzcy5oCisrKyBiL2RyaXZlcnMvZ3B1L2RybS9tc20vZGlzcC9kcHUxL2RwdV9od19tZHNz
LmgKQEAgLTIyNiw2ICsyMjYsOCBAQCBlbnVtIGRwdV9pbnRmIHsKIAlJTlRGXzYsCiAJSU5URl83
LAogCUlOVEZfOCwKKwlJTlRGXzksCisJSU5URl8xMCwKIAlJTlRGX01BWAogfTsKIAoKLS0gCjIu
MzQuMQoKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXBoeQo=
