Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92EC606A32F
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 19:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=urCU/47Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f/Y6WoZx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hZo9e+83
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lCOUhqRC0ivuf0OF/NnvYQqiuKJOeuY1lPDFnppwJig=; b=urCU/47YCMmQnYPM5BRV+r8QIe
	SsqsMKzjeJq1wKtBVkFi+pB5umQfoQc29vSfCHMu5ehv8WE77njeC24hQhvaM9/7uEgHxsqQDJjR2
	4QP7w/cFCnlumHb3ENZWipxsgXZTJV6xT0J7E8xLzIMfT0R0ufQMaUclkAf9/dXYZ/RBgyX47I4pa
	Z4fr4qn5tBK/irrsaNKQGgFuPYdo0pWnkuPyzBblN3yb3FbybeNsN1RUgPBR8grCV3Kyd7GdQLsey
	T3trkwIWL4TGr984NyNaKG1phUk5LQ2uWd5i5lZ+GaGuW+mgsyFLBFEh7GFxbU6LqdPnG1SL93Xxc
	Xafxla7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeq9-000000078F5-21i3;
	Mon, 07 Dec 2026 19:57:37 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeq5-000000078Dq-0pcF
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 19:57:34 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVuiq2631915
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 19:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nvApR0ccJ0bMEVjdTEazaJ
	KowUURHksxIOOrDk+icOQ=; b=f/Y6WoZxCqDXANSXLpFEKuXnWPbu05RWENbRuM
	za/1+GhFf1PLGhDFJd75Ng47ILYBYo++KRdJeVnflFtPRJnKgPc7BQavyGUMFpoK
	kJ/KTkDKSrGfHO7X6LUzPRGUuFxxChR4eAsb+jTeMMese1Ra2XVccBBCZZdagVA3
	pirc37NVmMNXtragiFBpnQwm0WVpkajqyl63TuFkuA13zgD+aVg4i3660h//UY4i
	9hiNTINs719pdHo2TqzVamslkkX8QUIp29nx2BXSU8vmW7W3eBcsP+mB/xIf11Tk
	MVBThqK5MCjfmmBJRCZj8vUpswUmmIq7f91ocSo1oPDbzIBQ==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vsuur-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 19:57:31 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86313f7f4faso4470343a34.1
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 11:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673451; x=1797278251; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nvApR0ccJ0bMEVjdTEazaJKowUURHksxIOOrDk+icOQ=;
        b=hZo9e+83JXyXouujQ5eSpr5Ew4BA/4wj/FA9xTZ1RWV4Sy4OoSsY7RYyxBqjfHiLWh
         iY6PZIOMS9BVFSCLHFKbNVrTSjyNmwMLPrrF486NIcRMvQIrlOsPJNsc5al9hbV0h3Aw
         ig34wpYT5jCz3S2IgPqeVxd7rYmaqA5yjQ2z69nMIrLoCuxks89BH80pKFonMyJZgdhe
         7Wz4QR7U4XQJ9e7W1XizlNjluQfGVu92JGy/SpovSQekenYttOGdpswIlxBmyL5RAWpS
         2r0jWoeV4191HVSk/zIGY49Rd8MhSdXTowStS8aiALSr14Jw+jtxTqmLaCZpa6pn1dJZ
         +M4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673451; x=1797278251;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nvApR0ccJ0bMEVjdTEazaJKowUURHksxIOOrDk+icOQ=;
        b=QCOOLe5zdtcgqjA9ZtBBVwzdxkCi5GF8rX/MzA6KUYrIQ/0trJr/6emaiu/YyRFE1W
         h7h92K9q6XlKl/mXG4j+uM61vvnMvjb3bIPh31w5Jx0aYiIH6PogG/sXEhGRV/nqsUlL
         iZhJyelNkNv8+heSwIpL69d1LMpQHnddX9r3SuqNPgwtKykUoIFlxhW2Anw4jb7FfHlA
         E8dI9/3IdNdoUl1AwFP7dheOh1PgqZEdoa3Z94iAI5pd6ud4wsmxf6Jxvo45WsnwibN5
         rfKJUtxywbzDYcda2/4pWWHnWB3Caj+e0MFcC29D5DVmoG8/eIfDfvl79hzC/aSB7Xd+
         pArQ==
X-Forwarded-Encrypted: i=1; AL+hErEpu4922id+GJEerFIqUQehcT5fSy0u0+/E0Q694fJm6q0DU8aCwC1XpfIiU83uQHo2YMdRe1+jCFY=@lists.infradead.org
X-Gm-Message-State: APuU4Z9f5LkRGkX3FQ1Av4apHUkzSpCoR4OZS4xXY90xIIzQMu+oOpFz
	jLNYSIoXatDcs5XNAwQPm4DuwmDYg3GbLmlV5SlZn5qSab6xU0lF6KyeJP7iGpN+e6XXupBFtYZ
	GmiOUTYmEffoHmO6s2r3O9ZpAPVjvF4cjAm0FNECc0cejykFsHISUP/acI+PWSx3SocWE
X-Gm-Gg: AZFdTZc8KW4nZoeoxkdYSdGLghF5/4EaOrEJ4IailvnBmHMAKPb/yexyF+OeuuStpiT
	2H6kz72u835Ljn1SjTxsa0LmCgBd9OmktVcEQYOvk7zwH+LZ77rMTmp6u3qy3AXDFAEmJ/rMPSv
	5ESebLIwhlxBsrSVoH6cdXFh7cpNdUUzN7JPh1Q1wQSGWVx3+qthx3fZArqIFCHWSxi4gy7/9Ba
	49/gTbW94ItqnN4NrX0kNNcecmSworMl0+fik6zKhABOw9ly1Aokf3VMKtBtVUoMXRIBd+vFjxE
	lOPOctLpELsfxoKaN2JcL8iw6BxzrpKzH+1JqsA9wqknFjSCHbSzDRgC/LDjBXxv/v2n7T18LuL
	/DGKHsE/KxF8JeDTAWw2wK5PaX6A6KFHEIdCNjn35uRLnEmBEuEM5o+UORU/DS5fzW/jMtQ==
X-Received: by 2002:a05:6830:82f6:b0:862:c9e8:576c with SMTP id 46e09a7af769-863f89e1d25mr10467019a34.26.1796673451182;
        Mon, 07 Dec 2026 11:57:31 -0800 (PST)
X-Received: by 2002:a05:6830:82f6:b0:862:c9e8:576c with SMTP id 46e09a7af769-863f89e1d25mr10466992a34.26.1796673450721;
        Mon, 07 Dec 2026 11:57:30 -0800 (PST)
Received: from [172.17.0.1] ([104.57.184.186])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm11444535a34.9.2026.12.07.11.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:57:30 -0800 (PST)
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: [PATCH v2 0/2] phy: qcom: edp: Update v8 programming sequence
Date: Mon, 07 Dec 2026 13:57:25 -0600
Message-Id: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzMDMyMj3fScytzSIt3UlALdgoxKXZM0c9M0UwtL8ySDJCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgCZlOK3cgAAAA==
X-Change-ID: 20260622-glymur-edp-phy-4f75f5897b0b
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Christian Cortner <ccortner@gmail.com>,
        Burke Cates <burke.cates@gmail.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1390;
 i=bjorn.andersson@oss.qualcomm.com; h=from:subject:message-id;
 bh=R5Y9Zhvb6ZJPjEUFcUOBqJ4bFd3qU5BT6j8pGDCV0K4=;
 b=owEBgwJ8/ZANAwAKAQsfOT8Nma3FAcsmYgBrFw+pAteZDpnFeWkL+2LwmejPjX0z5WC+rn8gY
 msY0yx682qJAkkEAAEKADMWIQQF3gPMXzXqTwlm1SULHzk/DZmtxQUCaxcPqRUcYW5kZXJzc29u
 QGtlcm5lbC5vcmcACgkQCx85Pw2ZrcXeoA//YlI02DL/1XOQui8E67K59iuT0pgFNKxJreSQLyC
 hWNsntpWDGFgIphO2AbHzFoS5uWQks+kfYZEkXGaarkGcM7nwru2tDrsB9vnDyfMnnQblz+fxZl
 KvYFONVHETU1O7/+ASH4SKHuOwaQtGHFXo0tgvTLKczw1gjJ/ItNZAIe8x5LViVXoY2oBWh3cJ5
 fUiXLnmeN5PE3ENA41yekSt5YBziCBW5ozxntGDohdI+jhB0P59IVjoXORiNa1YGbj+j88YuXlN
 d/5wpJWLaDrkiw51yNKFqvhg6QOyyhi0+JyALKWXMViIIDdemn32pJU0EYJi5oSo4+98agxMjQS
 5hFNSX2v+zldqpFIwvRrJnLePn2NSc2OKFfWheBZvIuZBuqxS/muVMey4BCCDmFS2jYzpuGpdHD
 Y++q2oSPOocCOwDoNpcHfIwbi5Lb9Yz79zgArBqPMvqwBRpdXSZgykT6W7HMCwj4UAq1lXhvYuU
 WQ4rFcgmSBnKtq1AMdXZqu6MhTwZ28hwwuKMqGWqTCtg9ZNkEdl+pQr+Za71OqMqK2XxDrUQXbw
 rysUiYdXCsSIB0P8Pqdq+wFFuuj3yfIfhPZ6lug779B+1AUOw6v3Ga8XgFT+M6yBNwthzXX9kyE
 sP43ROCgAAHM9dmrsYO5cqmzr8EuR4TzqvQJY1plWpoU=
X-Developer-Key: i=bjorn.andersson@oss.qualcomm.com; a=openpgp;
 fpr=05DE03CC5F35EA4F0966D5250B1F393F0D99ADC5
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b170fab cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=DaeiM5VmU20ml6RIjrOvYw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MeJUL5SlBr2Nhi5UW44A:9 a=QEXdDO2ut3YA:10
 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX2OInGoMOzIDH
 ybYpm9E/OIVCO9ia8sUGLsqg46GPddim8YYXMsdYff1wpgcYGM3AFbPUA5/yjdzh1ZhRiqi7A74
 c9K958+R7ib4MDI2Rp/ZB7JP9ZCJ4KE9KLPKz2aTIUgfuqiYa9jQVaRtDUx44yVKJfoS2WI77NV
 t0sSekPiZB28t0JX/G1o7tLkgstp79r4O0cIcsXT3PxZV6edmfptdjIZIc51teF1hf4+YKl82dP
 oubkzN1vC13U1wjvhePXoY0cHrTvLOB87ryZeRQbnAG7cfPlnq4pv8DwggO7BprVG0o8kLS35Nu
 tgng+LIXDnsGYgrjbMDKePtRyqfuN0OvwIPp39bzKqd0Q8JFsOLbVZYqUCNEe33Lf+qFnDUmr1d
 ZIEuW53rilZ5DoVQ2l2IoZ5oxm0nJVx1w103thvEm2Yy9wKZ5BgCImUd6rdPaWFweIWkrAvXLxA
 28m3C0y1Xj4f25YYDBw==
X-Proofpoint-GUID: oSoJGMSHH4EII-XEubE578BRUQnpzxsR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX/J7KmJSA/zEz
 IDXdIat961hNSkhQGG8fV1YwOwwoMsEK7vN3F+ENKATdlsvO7HZouxaMfi+1uemAvCUg1wJqzQY
 Lwyk7m7acbmVBgbpPq4u7wMg1nuikpg=
X-Proofpoint-ORIG-GUID: oSoJGMSHH4EII-XEubE578BRUQnpzxsR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1011 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070069
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_115733_360585_527A8B96 
X-CRM114-Status: GOOD (  11.18  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The programming sequences introduced for v8 doesn't work other than for
4-lane 8.1Gbps. For 2-lane 5.4Gbps link training fails and for 2.7 and
1.62Gbps PLL lock isn't reached.

Update the driver to match the documentation (and Windows driver for the
1.62Gbps PLL settings), to get past the link training on lower
resolution monitors.

Changes in v2:
- Write swing settings (DRV_LVL) to the correct register
- Configure TX LANE_OFFSET
- Fail when asked to perform after-PLL with a single lane, since
  expected values aren't clear.
- Correct confusion between LDO_CONFIG and LDO_CFG, make sure LDO_CONFIG
  values rate-specific
- Drop 0x20 bit from LDO_CFG
- Initialize correct DRV_LVL registers
- Fix bogus AUXLESS_CFG1 write
- Link to v1: https://lore.kernel.org/all/20260622-glymur-edp-phy-v1-0-814b45089ac9@oss.qualcomm.com/

Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
---
Bjorn Andersson (2):
      phy: qcom: edp: split power-on sequencing by PHY version
      phy: qcom: edp: update v8 power-on programming sequence

 drivers/phy/qualcomm/phy-qcom-edp.c | 623 ++++++++++++++++++++++++++++++++----
 1 file changed, 552 insertions(+), 71 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260622-glymur-edp-phy-4f75f5897b0b

Best regards,
--  
Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
