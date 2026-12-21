Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70135606A695
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e/AcoVD7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tb2dSsIL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5hrvg5G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pXGHRJJXET13sVgVCIdOPD7/c0dh0RnID70DE4xFO+I=; b=e/AcoVD74zfYM7Hcyk/LP1OpYG
	lnz4WIhWnm0tS0RpJ72iQ03/a1oKvK4WOzg5fOSqjDtoVW80kkgHAzrIfIl/LxkWwKCpHu3Da3Luo
	Hr/GfMSUEwR0AYr7JRd7EOBE5yAIOckp5rk/NS16BHrEMXDH+uDjERv4eBvWkHT/fG1kxqP+wkqek
	tJ14QDovoPjzqeNu0vtb8KTY3+oGuI0+fg7T/UQlAzukPyqBYvaYGmLoddfNTFjtQvMu8O4dqk7V2
	CXpG7sbIYOqoA9oEh+ei77COTJYKPSjjIs5oihkidQnwvru+bQ3X0hLTxdmgoGIl8DXmYX+28lSKU
	3Eumj27Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdzs-00000008FUJ-0hlP;
	Mon, 21 Dec 2026 14:04:16 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdzp-00000008FTE-1hE8
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 14:04:14 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUtdJ1288936
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=VkgueIwOax8GO8Em6OM/lh
	zn+rIiMAAnni/YJfw9OlI=; b=Tb2dSsILyeEQLPJx2xTc3VWuTisz2qQQBDCuBq
	FntlSyGqju0UlPnlG4UXXashwh70/LeY/tYc7wwbaKeQdZKNycnnwzLAjORswRw1
	aZ+Iz/1s6bDHQOa2mV/WXedEwHhpxPCwHsE4W+jOFqFmwJzwx3WokSAfaGRHxf70
	apuBLmDeJzxdT5tFQQFgEvAs8kupE9MjCBQz/VjOWBEaAFit7vsgIMvhaPLXHsv1
	0kX9cI0RmrA0wrQJHBOGO5YT3u7bSF1HoDICfiDGtdvwJoYtZnff1IN9U7HDVNlY
	Jbx3KGuTlCHYCCbIhFa8wMtFmrPHb22s6cyrEMr8yW7my1fg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx91t1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:04:12 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a36cf492aaso25155241.3
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 06:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861852; x=1798466652; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VkgueIwOax8GO8Em6OM/lhzn+rIiMAAnni/YJfw9OlI=;
        b=J5hrvg5GjbXqNej47WAtyKBKonbuH2bGqmlrkLNCRi0RJ6bIjGVJTGZAYBgtbB94+a
         9XnQsMRPOWD4zouxBj65/4xAMdVCHRERI+DGYvjZZw+i7aPBCft3j3E5IE6bPhYqogem
         BbE2RMPPYu4RrO5T+7zuyAPdqD2SoZGvPqhcyTZG148EP0RTbTJHxLqJ5zx5bdf7ZaxG
         QHozbL7kJVauB37GDdnV0c0X1vHqzJAfRdSJ59m3ZuHCu9FgYiXXgbpPfWyTGY5iJp3w
         wbsTXzE1s5cfEhV3kIepXbWtzYnSv+RVKsoiSNIv9okPMpxMNUbR934qHQ4qMkJhYVl0
         kWeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861852; x=1798466652;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VkgueIwOax8GO8Em6OM/lhzn+rIiMAAnni/YJfw9OlI=;
        b=jO+AoP/4XTYupBTzM6jk27Xwcs19pQr2sphiXVuKCOYAx43pv/Stie7G0j6jqIXDhN
         JCc63xu+bbVSmxrJlUHVv/1xrUrKhbFPeqD5mtqqr2IIySech3c1UMsOohjmyes83c46
         ofKf2/bzKupgIodj/7vgrpxgaeBacoy9MKqMRfkuXuk3qwe3hxgGBBta8ebD036QrzTi
         6w8jCG25lPy3Ed3Au3zEmaYTpiov0HoIq/nM+cLLJW6H7POio9TLTbfg03xptz10+NFU
         +ht+biDuxkbTrYPx0BQ7xLgxeNWhwD0Hp9m3/S1x3zsOqEcSNEvP8GUlDYTbGe2CHiLz
         c+vg==
X-Forwarded-Encrypted: i=1; AL+hErFquUgqcXojy5TUuyAkkCkW1D3XyYu8FkA+1A/uZbtSqHkv0zGd9eq7gcE9tzh49ky0YTPa3AkzHEY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHqHUog1YPKrpk2qL7RN3cS4z8c6Ab+xHtdhTB4UZ0QKBAuqmB0
	/a2Hqh6yKTM8XBuc+bJg91FQsjiQFB/WOO6AMs5YcCRh6KVIWb6SKsLxIWbF/XhF6ZXb65UYIOn
	adY6OgssEDXl61D1eoR7a2IYvsIL5I4VaGQoWyF8B5bvJTsOUC6nSXaNqH8kGjsjCR6pe
X-Gm-Gg: AZFdTZdXx0/sRBFfZV2kCxS7iKhNt70+uqYxTgv8ujKBv9jvLXIejxMyDQWKiDRioe1
	o2QNoOfbWGdFYegqIc8RgB7QbpvJG/unRLb3VBBXH4FwDHZiOuUoTf1Q03cyxGAHligN7F5wNGk
	DpotB3jc2IEK7hPGqbgO5gIH8NBkD1eoDEh5aWKKPWflAn8CSh8mMmGk5OxGLE0YBKLyRXXizZ1
	XAQLKRJQF7dINUVKdXN+O+C9Xj15Rlg8zRs+Rw2pfKuJKZmH8V19qsWgEDCRLpcUPPvUxWU9kV8
	A4xT6pYL2ZJEwJUXaZ5ABrWRXOr+eYG5KgGYZLSJ/XR2FmXqWdipnG4LPcRDhJZ9GXqg7yWiten
	7JseenfpM3nUz/+r3/0qeYQSliJfxk9um1ZkoxNTtEG9AcKEJjlgoK7ro0gtVYOfzgsYlVA0mVR
	e3h8W46Q==
X-Received: by 2002:a05:6102:8489:10b0:7dd:b2b7:3a2 with SMTP id ada2fe7eead31-7ddb2b704dbmr362041137.35.1797861851909;
        Mon, 21 Dec 2026 06:04:11 -0800 (PST)
X-Received: by 2002:a05:6102:8489:10b0:7dd:b2b7:3a2 with SMTP id ada2fe7eead31-7ddb2b704dbmr361969137.35.1797861851163;
        Mon, 21 Dec 2026 06:04:11 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cecdb319fdsm1577611a12.3.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:59 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 0/9] drm/msm/hdmi: Add Eliza HDMI and HDMI PHY
Date: Mon, 21 Dec 2026 15:03:25 +0100
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22QQW6DMBBFr4K87kTYQOyy6j2qLgweylQxNB6D0
 ka5e+3QZMVmpC/9eW/sq2AMhCza4ioCrsQ0TylUL4XoRzt9IpBLWahSHUujanDBg2cPo/MEeKJ
 fC13lbDMMjTaNFGnxO+BAlzv0/WPLvHRf2MdMyo2ROM7h525dZe49BGZPsEoo4ahNXSmtHUr9N
 jMfzos99bP3hzRE9qzqSZKq1LsklUimrgfrKvfaGLdDum0nBzwv6Tvi9g7RWUbIJYptMeElwr9
 Hpo3bH0nA1zZIAQAA
X-Change-ID: 20260824-drm-msm-hdmi-eliza-b3da5ff57851
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3572;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=no9vNS3EtC1lhd+EcgprKBcMmIyGNQvEMoYTQTmBXf8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTG2zdPzHWMs23h+ZXKYvPrg81OFD0YAV+ABM
 LRnHdmX6/WJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxtgAKCRDBN2bmhouD
 17FCD/90o8ABDQr1QANolIHBZFSmuRi7SmIGko5+DA6opi8KbMQ0BKA3Ku7dCUQ3uVItwAb+C2h
 ozoRe17Sgjmv7WIrS2tAikMnP+7dSWRCUQe/YNPkIwOyfoE9eE8sCKB1SuxY69JfZflpT+mGo4/
 9NA2WDObMJXFxhAnqZDsug/lYUoWHlVMN2la1+ynRK4NJy0vRjMXsjUJ1Q3QmHiWJvEGY7C1Qzy
 +zp5x4CGqR9WL3pGI+jvv+wXOhpfqbJITFMf8Al1W32GrGHz8iR2sQQ+7JRq6XNoWyBD//WHZ0c
 CO1FwJLGSum9JdDYyASUA6vUc46xyDhmkqaDz1dYeLP4hL3gGwemWCDqcJ+BaGQ3JdT6X9l7azx
 tdseLw6s9GkhD7IEbjtVyahkVxxL59yTQSYbuO/V05RykV6S6LWE0kAODV+t85rVaKmBbTF/CTM
 10Af2YtpL+mGqYDSF3Fylps6Zv4qHySoA3VDd5ErbX/YF++K2Wf9Y6WZqkX5uxCeaefUnvKBW/h
 X+c3FVueHD3b8Zjpfy+OZPoH5pQ817TZ1xs2fFWdR35RIH52QkjV5uJfwRokpRczx0DOjZaYXV3
 YLe2jOAtWR0oPN56Ld3FLj5LB4+DztBloXaQsX/9Z47HisRSGXoPN/VAAbH8g+zyMb2Zaz2MIfZ
 VrpgkEKOushQz5g==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX1r/O4j+O8vHt
 njZbKtDodc4MKcTMM74h/2nQWujpvQSjO7rF7K6IhG0rsMiotNf7h3j9y4bMFLcIu7MmcO4IlZ3
 8StAa1GkFaxvM2xcsfLK7zoJ7mN0QZs=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b2931dc cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=tBIr6eRoLzmxCL20_IEA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 56dwRHvode6S7rmX9hEXBQvYkBaJQAUL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX7DTawgZ+qGTD
 grbP4IUlD6lgMC+QVby9g57q6Spd52zOzbeqK7Sl8OLK40pl8wGnUwb0Ft6fmMhww+/bL3szt9w
 uXlczkdfNn0g9wlvtq5gBs4l7M546XJtkpntTMGhS52Ex+h/6c3rRQ3+XiU1d5bFoHWSYBtkwYB
 MUsiUrdcFjjlZo8J05PvNjO/2TMCpPIcLIpXCv65voljQVHd1NT2Ee+1gZvX6jX02ZmlFsep9gt
 a1FyTKr9JfNwUKYE1LHFzVWqpDzMEXkufx5GeZl8ZJ5vp2zL9ahuypTTA62l7wXA+G9AttGoTuP
 ACkCABRY0HXryvbPFWqCeVaAhFoQ68sb/d42/2m88J2S2vxH/e2SMubJxdPjqYD5346yp70epKL
 rN5J1PP5dqZ/juFdPmPHZMM4wSnDnXirRxDfKs3epnafRnLL76BKSBb7qF/wLcbrkF/Di78K52v
 +hx8DaK6JL7aeGyT6rQ==
X-Proofpoint-ORIG-GUID: 56dwRHvode6S7rmX9hEXBQvYkBaJQAUL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_060413_476817_0BB409BA 
X-CRM114-Status: GOOD (  13.15  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v3:
- DTS: Add 600 MHz OPP
- New patch: drm/msm/dpu: Add INTF9-11 for Eliza SoC and other variants
  (split from previous)
- Address Sashiko feedback: quite a lot of changes
  - msm_hdmi_clk_prepare() only if bridge is powered off
  - Fix error handling of dev_pm_opp_set_rate() and clk_set_rate()
  - HDMI PHY PLL: Correct few 64-bit divisions and rounding issues for
    PLL
  - Drop unused 'pll' member
  - Correctly handly uninitialized PLL after SW reset
- Link to v2: https://patch.msgid.link/20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com

Changes in v2:
- Drop applied patches
- DT bindings: correct compatible in allOf (doubled vendor prefix)
- DT bindings: re-order properties, use generic node name for phy
- Implement review:
  - Handle runtime PM resume and enable failures, as well clock prepare failures
  - dev_pm_opp_set_opp(NULL) when unpreparing the display
  - Implement Sashiko review (see:
    https://lore.kernel.org/all/20260828141923.8E5F81F00A3A@smtp.kernel.org/)
- Handle different TMDS clock rates, including not-perfectly rounded
  174499999 Hz
- Several Snps phy driver changes after more debugging, including
  implementing proper recalc_rate() callback for PLL

- Link to v1: https://patch.msgid.link/20260828-drm-msm-hdmi-eliza-v1-0-67843277de17@oss.qualcomm.com

Best regards,
Krzysztof

---
Krzysztof Kozlowski (9):
      dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
      dt-bindings: phy: qcom,eliza-hdmi-phy: Add Eliza HDMI PHY
      drm/msm/dpu: Add INTF9-11 for Eliza SoC and other variants
      drm/msm/hdmi: Split PHY init from power up
      drm/msm/hdmi: Add support for PM OPP table
      drm/msm/hdmi: Add HDMI for Eliza SoC
      drm/msm/hdmi_phy_eliza: Add support for Synopsys-based HDMI phy on Eliza
      arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY
      arm64: dts: qcom: eliza-evk: Add native HDMI

 .../devicetree/bindings/display/msm/hdmi.yaml      |  67 +-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      | 109 ++-
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          |  70 ++
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi            | 103 +++
 arch/arm64/boot/dts/qcom/eliza.dtsi                |  99 ++-
 drivers/gpu/drm/msm/Makefile                       |   1 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |   8 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  15 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   3 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   3 +
 drivers/gpu/drm/msm/hdmi/hdmi.c                    |  44 ++
 drivers/gpu/drm/msm/hdmi/hdmi.h                    |  27 +
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c             | 156 ++++-
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c                |  32 +-
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8960.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8996.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8998.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x60.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x74.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c          | 757 +++++++++++++++++++++
 drivers/gpu/drm/msm/msm_drv.h                      |   5 +
 drivers/gpu/drm/msm/registers/display/hdmi.xml     | 140 ++++
 22 files changed, 1611 insertions(+), 33 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260824-drm-msm-hdmi-eliza-b3da5ff57851

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
