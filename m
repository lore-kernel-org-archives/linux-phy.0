Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F946606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k3j8WbHI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=VWFk1/NZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCVbQ8cY;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ALfAzy1Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vzIERMZ0z8if/e+24Z2RFisv4JqEbCy6lj3RbZlbipU=; b=k3j8WbHItNUwQLF3rmZf1AeLv4
	/4eXXw9S5dSIskt4wJo8vHGUgZPDMQ2+YO7c4SfLzrYx2TBioPkK42stn/0IPHks6p4bKQJ+5AC2z
	xsoV3+xri+7oG83ywAGtBk8lXaRFq0GBV9GGfuQubggL4cU597QRUs/KmE9wWgftvEYq2SHEFdfmg
	mVhd/6ueNFp9om4Hy8MbEobYLHa2Mi9yT1MFHFq5W7otPDtiZL8KQBszYACQwMxApaQM1Izo4GGqf
	5ro9a1tFbBYTxcNgyUVHMRN6BsZJG7Ia2gpeJPq4vxdmnDtDTWerNZCXC8hsfKOgOvMj+M/TvswdD
	KCAtUD1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8a-0000000AyRa-12vb;
	Wed, 02 Dec 2026 10:00:32 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8Y-0000000AyO4-1xSU
	for linux-phy@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:00:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=xqbltZpLe7JYrvYEpOzlSqThlLKXwtzYake1awCJSD8=; b=VWFk1/NZpFyMxup7Uz/pdB8w18
	wLVeBndr9Bj6MlE2mNtA2KZJOy6qqk7iBwHOcrZ25gk37XrxMyp2xEDoXqeQzp4/N/+YqNPCf6I23
	Zy1M40ZCAhexONlHmQHVtX7OXktyRCg6/FmDFFMQveUb99RrDsiTUMqkR24v4x78CkNRJIVPdExRO
	eMqgNkLaxLQ89CwgKyZPObdRIzCSnorU7D9zQ3L3KrCUz++KhTdTVMwTVrtWItcUmw008wpx7ae/6
	0GLCPEsqfhVhBNaC1e4hH6UqHzhdjOypFmfjsKS0+rXYOWRF8LCcaoMfUWVJXM+HJCMzVsK/NM3bl
	Q7xjXJeA==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8D-0000000C7Ns-1lq1
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:28 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pAv83684801
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:00:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xqbltZpLe7JYrvYEpOzlSq
	ThlLKXwtzYake1awCJSD8=; b=kCVbQ8cYxSGY4e/FRBPRsiss8pp3Bchp5l1cvV
	PH8c0v2e953qJN4RNS97oAYoVc+6BmApORfAcX/s9I5qazYLBZDVf0LXo9xOKnKy
	krAMtB3zcz75ARcUnVvulTuXNF6rYfUyfRW/MMtXhF72gvY5TRAh7pbKGgF6lxuI
	IzEXX7xrfrn/hU3kWUHrObhN8M+EgxdykhZyHLwOlx5tfqC+hb8TG8KCgzlwug6G
	t86feQxvVHZ4ylQWS4PEd1/TQqCwn+sNUQyPhFjDjEPFEEDq8hQ5qxUmsDG7MFhB
	ogHH8k9D+HaipJOuONh/Sk20lGBX4xaOHXbzDYSF/s8k2ggQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b013-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:00:01 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9210a12765eso230365526d6.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205601; x=1796810401; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xqbltZpLe7JYrvYEpOzlSqThlLKXwtzYake1awCJSD8=;
        b=ALfAzy1YtudV3/g9tO8vJ5kfi2uyuYeBrRS3nSmRzY7OS1kt1MUuh0m/Wig4GIeFVr
         wMyckwDtBt7VtKSERtUbNg5vepsAUdnFE8AEbcDbiGa/sCN1Zw4gKotAlCjRFIpl/FvR
         Tj20w7IB3/0+D98fEmHZ4exnYqSXi3vFvod4jV1wskOx3qGplUQWtrCI8AJ8X7epTqfa
         6H9DfhNxC8zMzA6Pm4QA4AfnbH3taOBifkH5mtGgzc+4sohoH9iZNtyskqJ5QRovBQ0O
         cb+248S3Ch0hQ6TNvtOxSx1Jo0DhJ+Kzwk38fWuH7WJ2zijC0z2kEcgQ6jEsbtbvM/jo
         GRqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205601; x=1796810401;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xqbltZpLe7JYrvYEpOzlSqThlLKXwtzYake1awCJSD8=;
        b=DVQ669ZM88mKjrR3d0r4WWrr+1UPyUPMMCyAcXqwJ8kHBd72TYcZc7N9k8zKisXuRH
         gGJ4OCgrknlOaurPTBqdFNXDSv+pNLblPTZBBGwAoWuHzfLmyb9HosHDB+m4gsqOzpTz
         hRFvJD62yBDo1r/vONHkj5JfDsYnDfKjXX/GDGHyGWL1somm2IlBBNxnGAItnUfmYIDq
         wYn6lco9T5cAX6aBGlogfIvgpjnP1+P6foA9h2RHp96aYDLePLUqjT88KBr//BLUtDQv
         CYUYMAWtBJBfoaDR0wGKqM+z96W7bra48od5VSL7AZCcP+aznm4mXfkNxub3TCY9WKEk
         WXiA==
X-Gm-Message-State: APuU4Z8Xmr4gZl7fsqpvuN8dU0Q7Be1889PFPYEMWXJdf+mM9GhP1web
	tAv//BhQp9iebrPCbyiRQy1xlSBqIMCeJfyWDJVxHLzHsTd2oxS95WXf6pbZkZZ5bjNMI1+P3di
	Lp5IrSQEZbUJ9uqkuxFSIX2VPjVDnHIWKvGaFh0725YTofi732i3e9mdc0Cafa+x83QPgtjTHgz
	8LBvU=
X-Gm-Gg: AZFdTZd5KQ/03xCR25FSPGm/pj3uWIfoC01X2+LDTXVE4o+WsFfJQYcTloFg7xqCA4X
	SHYAnpGOfM8PaFs21IKuwHKicNms7E/6r6ZhvpflcKTnhJgFrSr35cxwbJAeq6sIzHCFUL/W+cu
	3H1KID/4G7Za6rNxOyGHbsTZeXk9PgObJJ2dw9AZ30VCp6cXhYcA13gkw685AUwwg631E/5oQ2u
	71827EamC7QRQ2gmxZ1fNUfZqri0fSHf912NTsEpgbnWqiZKHyww+Vr+6qptk1wWZfCsUjAn0w0
	16oFTXq0fU6RxBBJAkokpoLwhjIrqHEw7MZotaE8y6KC0ilDyuyAtmY8eBBQU1JHk5YXp8YQMzr
	14LThN0NbDNn1y6FJxX7ghsdwKr0IH5pgTHrwKwumovpZFo8iyqv0tG5boMu0LaL4GIghhL4ecm
	HL8IlIBF3mVnlB1UJHTL3TwaR7HXlUaFYrDSrJfWXd+w==
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id 6a1803df08f44-921349daf4bmr771625406d6.5.1796205600701;
        Wed, 02 Dec 2026 02:00:00 -0800 (PST)
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id 6a1803df08f44-921349daf4bmr771624936d6.5.1796205600133;
        Wed, 02 Dec 2026 02:00:00 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.01.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:59:59 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v8 00/23] Add CAMSS support for SM8750 and Eliza
Date: Wed, 02 Dec 2026 17:59:32 +0800
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAATsD2sC/4WOyw6DIBREf8Ww7jWAgqSr/kfjgvCoJFWUq6aN8
 d+LdtFlN5OcWcyZjaBLwSG5FhtJbg0Y4pBBXQpiOj08HASbmXDKBWNcgrYWcBnHmGbwMYHRPSL
 EAbBXjaAgqDS1dZW0SpG8Mibnw+s03NsvJzctWTT/yi7gHNP7fLE2R3sIJWOs/itcG6CgvOeaM
 VUJL28RsZwW/TSx78scpN33/QNSQbJY6gAAAA==
X-Change-ID: 20251126-add-support-for-camss-on-sm8750-506c4de36d88
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Atiya Kailany <atiya.kailany@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=5886;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=fIDj6ehHO/7E9TH0kfk6BodpsKLKIS8vgk/qmD2ahe4=;
 b=EOEtxqXOlNtgh+8XOc85gUI5EsWJglwZ58DcQt5gGXC5LAWPOCwJAiUD13lVz6G/VJUjDfcan
 TmhDB1LJBGGBFmypM4clU7uC4GQtxWfktvQhGJ2lHFpTfoleD2xvwPX
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: _Lp4OAzMdS94qu9WqtFLZrBD2AFjbGXG
X-Proofpoint-ORIG-GUID: _Lp4OAzMdS94qu9WqtFLZrBD2AFjbGXG
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fec21 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9sjLsKIueb3xIhnBvT8A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1AJslWoupTJC
 LRt0VBBD6Gqr703hoJl1Yq0wRCEI7JizjkJFMllC2QtMBegozP20VhlZvFP/7i59Nw93511uscj
 5jMhmqwQRl38/VUM62GDD00quWlcsL/Z5YCPYCvNeDPkx+MRcpStOIuvgEpRlIx1cVQq+m4Wmt+
 5HYCrY8ljDQWT0dI8RFi8a16dKW9lCn8IEXWeMq6gkN/e9G2B8mr8RjKK998TjBvepaXIMJ2KKZ
 TxQittjPHaSq+dz6jkIJ/lYhmYPLQk1LOnhAgU54vcsxAb6oov9Npe4nr0+k0o9bxWkCjpPLw6t
 3rjEyN7JkbqljAmU47uNwsY7MgRWgcAwOe0Nm9qSb9MPcPvq8q3WwFUj5oG7g73Piztoxp5Vf0p
 KrKdYLHtaNGzAw+jbHk7TQf7Y9N3GnmBZGa/3coZuIpfRTq91qOzy2ENLLLZga0f1ZEiO2fuLA0
 eSM6aYfdlwV2wRy7WcA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX98bWYDj79g/u
 +Zxh9LmhRv+F6peYUrdcgttGJEBKk5pwkWosssbdAimZtFjHb/6sBMaa7q0qfXcX3BKYa7tRSWQ
 jwMR3zBbihIIyDSUcvGKPT/PUJEtKpM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100024_906655_83F0F4B9 
X-CRM114-Status: GOOD (  18.90  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds CAMSS support for the Qualcomm SM8750 and Eliza SoCs.

SM8750 has CSID 980 and VFE 980. Eliza has CSID 970 and VFE 970, which
are register compatible with 980 apart from the VFE RDI write master
client IDs, so Eliza reuses the SM8750 CSID and VFE support. Both SoCs
have TPG v2.3.0. The CSIPHYs are described as standalone
phy-qcom-mipi-csi2 devices, linked to CAMSS through the OF graph.

SM8750 has 6 CSIPHYs, 3 CSID + 2 CSID Lite, 3 VFE + 2 VFE Lite and 3 TPGs.
Eliza has 4 CSIPHYs, 3 CSID + 1 CSID Lite, 3 VFE + 1 VFE Lite and 2 TPGs.

Changes in v8:
- Rebase on next-20261201.
- dt-bindings: phy: Make qcom,sm8750-csi2-phy fall back to
  qcom,kaanapali-csi2-phy (same CSI2 PHY IP) and drop the
  "phy: qcom-mipi-csi2: Add SM8750 support" patch.
- dt-bindings: media: Use data-lanes = <1 2 3 4> in the examples and
  align the descriptions with qcom,kaanapali-camss.
- csid: 980: Issue a single reg update after the AUP address updates. -Bryan
- csid: 980: Drop the unused lane_cnt in RDI configuration.
- tpg: Drop the TPG gen1 version gate change, v2.3.0 is already covered
  by the existing 2.2.0 check; retitle to "Add TPG support for SM8750".
- Eliza: Add Eliza specific CSID/VFE clock rates following the Eliza
  camcc frequency plan.
- Eliza: Select the RDI write master base by VFE version (970/980).
- dts: sm8750: Use the kaanapali CSIPHY fallback compatible.
- dts: Drop clock-lanes from the CSIPHY endpoints.
- dts: eliza: Add MCLK4 pinctrl.
- dts: New patch: sm8750-mtp: Enable S5KJN1 camera sensor.
- Reword several commit messages.
- Link to v7: https://lore.kernel.org/r/20261114-add-support-for-camss-on-sm8750-v7-0-8ff2a11835f6@oss.qualcomm.com

Changes in v7:
- Rework the bindings: describe the SM8750 CSI2 PHY with its own
  "qcom,sm8750-csi2-phy" compatible (plus the matching phy-qcom-mipi-csi2
  entry) and move the CSIPHYs out of CAMSS as sibling PHY devices linked
  through the OF graph. Drop the Reviewed-by tags of the CAMSS binding
  - Krzysztof
- Add the "top" register region to the CAMSS binding, a PM clock list for
  SM8750, and include the CSID clock scaling patch - Loic
- Clean up the CAMSS binding (reg-names, clock names, unused clocks and
  interconnects, iommus description) and reuse the SA8775P TPG resources
  - Vladimir, bod
- Rework CSID 980 and move VFE 980 into its own camss-vfe-980.c with
  dedicated SM8750 resources, dropping its Reviewed-by - bod
- Drop the two-phase CSIPHY patch, the CSIPHYs are now handled by the
  standalone PHY driver
- Add the SM8750 DTS and Eliza support (bindings, driver and DTS)
- Link to v6: https://lore.kernel.org/r/20260721-add-support-for-camss-on-sm8750-v6-0-a5f841061d18@oss.qualcomm.com

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
Hangxiang Ma (10):
      dt-bindings: phy: qcom,x1e80100-csi2-phy: Add SM8750 CSI2 PHY
      dt-bindings: media: qcom,sm8750-camss: Add SM8750 CAMSS
      media: qcom: camss: Add SM8750 compatible
      media: qcom: camss: Add PM clock definitions for SM8750
      media: qcom: camss: csid: Add support for CSID 980
      media: qcom: camss: vfe: Add support for VFE 980
      media: qcom: camss: Add TPG support for SM8750
      arm64: dts: qcom: sm8750: Add CAMSS and CSIPHY block definitions
      arm64: dts: qcom: sm8750: Add CCI definitions
      arm64: dts: qcom: sm8750: Add camera MCLK pinctrl

Loic Poulain (1):
      media: qcom: camss: csid: Scale the clocks with the CSI-2 link rate

Wenmeng Liu (12):
      dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Eliza CSI2 PHY
      dt-bindings: media: qcom,eliza-camss: Add Eliza CAMSS
      dt-bindings: i2c: qcom-cci: Document Eliza compatible
      media: qcom: camss: Add Eliza compatible
      arm64: dts: qcom: sm8750-qrd: Enable S5KJN1 camera sensor
      arm64: dts: qcom: sm8750-mtp: Enable S5KJN1 camera sensor
      arm64: dts: qcom: eliza: Add CAMSS and CSIPHY block definitions
      arm64: dts: qcom: eliza: Add CCI definitions
      arm64: dts: qcom: eliza: Add camera MCLK pinctrl
      arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
      arm64: dts: qcom: eliza-mtp: Enable rear camera
      arm64: dts: qcom: eliza-evk-imx577-camera: Add DT overlay

 .../devicetree/bindings/i2c/qcom,i2c-cci.yaml      |   2 +
 .../bindings/media/qcom,eliza-camss.yaml           | 283 ++++++++
 .../bindings/media/qcom,sm8750-camss.yaml          | 298 ++++++++
 .../bindings/phy/qcom,x1e80100-csi2-phy.yaml       |   9 +-
 arch/arm64/boot/dts/qcom/Makefile                  |   4 +
 .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     |  84 +++
 arch/arm64/boot/dts/qcom/eliza-mtp.dts             | 187 +++++
 arch/arm64/boot/dts/qcom/eliza.dtsi                | 533 +++++++++++++++
 arch/arm64/boot/dts/qcom/pm8010-eliza.dtsi         |  81 +++
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts            |  71 ++
 arch/arm64/boot/dts/qcom/sm8750-qrd.dts            |  71 ++
 arch/arm64/boot/dts/qcom/sm8750.dtsi               | 755 +++++++++++++++++++++
 drivers/media/platform/qcom/camss/Makefile         |   2 +
 drivers/media/platform/qcom/camss/camss-csid-980.c | 473 +++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.c     | 212 ++++--
 drivers/media/platform/qcom/camss/camss-csid.h     |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-980.c  | 219 ++++++
 drivers/media/platform/qcom/camss/camss-vfe.c      |   2 +
 drivers/media/platform/qcom/camss/camss-vfe.h      |   1 +
 drivers/media/platform/qcom/camss/camss.c          | 385 +++++++++++
 drivers/media/platform/qcom/camss/camss.h          |   2 +
 21 files changed, 3631 insertions(+), 44 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20251126-add-support-for-camss-on-sm8750-506c4de36d88

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
