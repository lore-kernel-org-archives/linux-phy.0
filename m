Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42852606A330
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 10:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KSRACjGT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6CoHIf0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImgCUQo6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o62ZkUG9L7uYjBOqqD+787Ycg/jCDvxbgtKTPVQ/NSw=; b=KSRACjGTL8rWQz42s+mWSCTRwF
	j1aweg9t0JOTthPUZGPuJMt+sV6en2pNRee7bcnFSGSerR7So6OuVWESBBY/Tb1eYwyiUuIayktgR
	Nkm8/hHm+/Xs3+GzpqfKXQcslMkIDdnoSiPQmdYDKa/b9PKM9V0Asoe7t1snhDj9k+z991ZV1zDVV
	+ClLsuujgxWExtu2EVGRwD9Ncv2dY1ptYwuVP2VoEceL160B/FN1swxmUFJ/aSR3+SCRXWiOUy7y+
	6gSJakLyWedPnC8V3hlwsEWsMmFUqlWyogD7tEuOf6p2S/F/eMLap/ZE6aZbqtVFrEyFpSkY+nByr
	YEpjV0lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasdd-00000008mk3-06ia;
	Tue, 08 Dec 2026 10:41:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasda-00000008mjD-12OM
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 10:41:35 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85kH9q4098323
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 10:41:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=; b=Y6CoHIf0Ed+XZx8h
	5a+kvYQ/e7Ntvr4g18P5pLCx7a+oF8/elxvisrBmaalX0npa2Ecb0HYum7vfUda7
	1uX6aTOcfBz8GDh+4I3+q663Sl78jS0OKM9FNcGtNqIpuIAi2UtA5GYmhTil4Ssw
	30rWIYu9FGvLr/HQ4aX5mHcVdeQ6bNS+tz81zJ60il/SoJEc0PEBQ89/tBW0luZG
	p5fWSiAwU55X1mgTmdd9sss+f9m87GWG8qrShsYEY3YNdH10UEcHfJmKwk8xMTob
	1E8doYvgirJxYtxNPs3JlwJsOyA9Iz/1Lsmtkrwphe7wY52VEpSmVcWtc1tdaXNZ
	gPkB+Q==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjhhy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 10:41:33 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2273d58baso1494781b3a.1
        for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 02:41:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726493; cv=none;
        d=google.com; s=arc-20260327;
        b=dIvNBmSLiN2l4C98APcSWNISvAjEl7cIm75YTYU2amKY3hw0NWoP7TSqpQBTH0ZQ5/
         sXD9D88PPal5bpIz74GXLLog3ZK20237WvkHfta/SknijXygUJ/0niEL+b8JGq84T0OT
         3X+AhVN+o3Rzneve41aM7f6EnrApNx4y4HEwRc26mNdq01Pxfq63efS2IwDk6H4M17hk
         tzlQryOHy5nQQrnZbseeXZgcYLt6aTBt2lI7sYEScOGglWGSDNkDs/zVlzeoBZr5UIRT
         fd7NLRSEIVQAuvklupz8LuDSkCTZ8p6334Py3dYZLKlTozaD39vJeNjMrXZ8RA6lSL8b
         OUsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        fh=htAVmg7n5so5rFGJKb2W/tGWAV6ARALSN5ZkA3JFVGo=;
        b=DPsxYzmWRfuWmyyzB2fUjWGt8VdG6rXrFs2/sfBZtUzMBNfkYapcOF3rswMjLvk6t8
         GvMarZpTPmISO2r3DxgoW9ybTQPD2gbf+cdRBWR9l0EUru5jjC3kJ7s3wZ4eMKnVP7yp
         Stnf8zOi/z/2aRC/vTzeT9280zADEopoOhFYg9oD8lj9U8yZ1cEUlGvKWwlUVAbET9yb
         jcQ0nSjQxXlLN/BdNJkCeiolaL15RKvNVW2CF0U5GQDnLRdrImLNWvrpWA7EkeBVhRiS
         1P3gS/JTQZ9m1H/xdRW4AhCeVgi4x/fDJQEyiGLaKFS96iSB53MN/OwiuVuWKpoD67pD
         n1bg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726493; x=1797331293; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        b=ImgCUQo6WfkAj4TIyfuBMd++W1hsi8CyVB+wpbNv3KHS7bGjuVRe1a2tMwIorH8/Gx
         3GhcEFwPEo1knm6QijvILnik2JPCkgvsfAaQFSey2asVyJvSmouP47icCEtxTJAMlHIy
         ne8Ox13hW+cWLZK08oQuri1Y38FqVBaIIOPuRFvJaiDgYx+NooAZtD5MVVnGGXcowC9S
         63VUmuhWhKf3/KbyuBal2y/xzLfFg80ylLSLxH0yH0l+JBrVyKsNkiFDuh7gYLV5ABkG
         0e13geQ32J5E5pEOkycUfl4JLLDhjQnT1y43gg0sZyWtaCf6k8Y4+ibctj+sHNhe0xXp
         54lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726493; x=1797331293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        b=27M9lMUD2zIV2ljOPcuHPkn+FuGV43JybpSRTqb022zCZaVOoRh/VjFHGQJTQNV5Ai
         5+h/ePz/eo7QFQxJjAsrKKN/X4Rsyulp33n/0ezeO9/IHbPrSCQnDpwrgsSw/KlO7iDn
         LcGUd/SoEGv94wPYPvkcsIsvRjXdnZVvXcZe1vbDWBjx4qSwc95Ru2O5JL6Q0lXmGw46
         qEw5JBUBOIg0aglWIPpDtrnCY1MMWmbuK3JdHWrfB88VBwdjKQNmQn34oTtUZ4TwGPlU
         Mm+QmT5rgWrqQEJQl4r2cwEzIH51EZ7n5vAg2sC2pAX90o3KWDXbEkahwZqEElnBSeHs
         5B6w==
X-Forwarded-Encrypted: i=1; AL+hErH8ux4dw57TqpVfH2uFktlBxVI9kuon2gmWvbDPcyQ3asr/RLFtParL0m4/gkJOa19kS2u2G0kvY7A=@lists.infradead.org
X-Gm-Message-State: APuU4Z+6PHOaLyWDRHmZSGcFdPekUg3s/m3UJf95AK4Lc5Cq7QZXvhSh
	eiLPxKGGL/z9pglaScEhSwt8gXSmwt+pIWvyM9L3ZRFOPfEfP4Ou9TNx4IjH0cOQFMSvi+2pnWY
	W3YEKZ92C2szwOrYioBqGQ5HwaY3bq74/714CKDE36gfZEgIcknbXiMCoEOMQg82uyMEGsAP04c
	D5rIkw0EP+pJvPAzHtT/UqUYJb6BCronzerzNo6IoCoE4=
X-Gm-Gg: AZFdTZcerWUBoKl1P3XlG65mTHiJ5ev32DJvlldFBYQ+2UrioeYrfAHQ9mcQfHB0v8a
	/7TE7HQvT2/njVPDemFw+moAa+NiqwDGBWVDNYmutsjxnAtfeYDzZiDWlXwrRrvXrLD7C57xbig
	PNUW5y/FflHYMx/jrrjBgBBqU2Z/Pxl+GoMHFsVFfAZS71kh6zx6MXPOzlug==
X-Received: by 2002:a05:6a00:391d:b0:874:705d:f640 with SMTP id d2e1a72fcca58-8de2e0efe06mr10937224b3a.34.1796726493085;
        Tue, 08 Dec 2026 02:41:33 -0800 (PST)
X-Received: by 2002:a05:6a00:391d:b0:874:705d:f640 with SMTP id
 d2e1a72fcca58-8de2e0efe06mr10937195b3a.34.1796726492611; Tue, 08 Dec 2026
 02:41:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 11:41:20 +0100
X-Gm-Features: Aa3M54pQAt_n3YY7P1P0gBdxHXv-L32CJ73Y6aoQ8hsrD-VY7earZpXagLAQBmc
Message-ID: <CAPx+jO9FfkW=2nVh-gAyAQ-PrVZWGg3vhU8eGFGomLoWgMS8pA@mail.gmail.com>
Subject: Re: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On
 during host mode bus suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
X-Proofpoint-GUID: Mrw0oOnV0JaO5XB3AKvsMpYnBtyKBi86
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17dedd cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=rPNMpdDBTCUBxUi8fCkA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX/GOcKy3j7EZ5
 Oe5csaP9TIaPkHDcQ4NH36g1zAvtKiicXQeRajR406o5/2kU+o2Y2gDnEx3yth/rxLVMGQCTIu6
 U87xdVnx9leXr6N3RFGqJKR9sFJSBGo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX51UfaxERISRA
 FHEZns04rDm4Sk6fpFVDGlzOgrIziVUpkTUF/hEaxRX9nE12M7muN0wrs4ANzI+52amaLsL3okJ
 vaqdLbut730Z25ZYnTywtHb4mTYt7XXlsSEtNvEloyktyrUMryX96BuNN8clbVCAkh2HHZdOuUC
 tGopZvHRoU4Dk4RsSaL+OWWQwPZZE6kovDfPT+x6KZnC52e3mrRaqSuxdNXL03E/XHSSlzxalw8
 6EKgqZWGjgnIDaNjg4Pazq7tX3u1vQr+7K31M0Ual7cILKk8wwoEuSGedrt6CHajf2bXJImxBpo
 nY4QvGxdaWBHVeM4dSm65YIsgvc2ydznvFzK3JsGsQfJBl3/fPnrSIIMutIuDgRZg/YKbBrS+vr
 cz3Qv9Zp90TZKzAh4uVxDOKNagHumh925R+NCSzrI7AoBgg+JGfwtL5oeqGy6E3sDMv0iCry0qh
 AswwcA8vydZmA9l7rTQ==
X-Proofpoint-ORIG-GUID: Mrw0oOnV0JaO5XB3AKvsMpYnBtyKBi86
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_024134_317351_3F21272B 
X-CRM114-Status: GOOD (  19.01  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCA0OjQ24oCvQU0gSmFnYWRlZXNoIEtvbmEKPGphZ2FkZWVz
aC5rb25hQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gRnJvbTogS3Jpc2huYSBLdXJhcGF0
aSA8a3Jpc2huYS5rdXJhcGF0aUBvc3MucXVhbGNvbW0uY29tPgo+Cj4gV2hlbiB3ZSBwZXJmb3Jt
IHN1c3BlbmQgaW4gaG9zdCBtb2RlLCB0aGVyZSBpcyBhIHhIQ0kgY3Jhc2ggc2VlbiBvbgo+IHJl
c3VtZS4gRHVyaW5nIGJ1cyBzdXNwZW5kIHVzZSBjYXNlIGlmIHRoZSBkZXZpY2UgaXMgd2FrZXVw
IGNhcGFibGUsCj4gdGhlIEdEU0MgbmVlZHMgdG8gYmUga2VwdCBPTiB0byByZXRhaW4gbWVtb3J5
IGFuZCBhdm9pZCBTTU1VIGZhdWx0cy4KPiBTZXQgR0RTQ3MgaHdtb2RlIHRvIHRydWUgdG8ga2Vl
cCB0aGUgR0RTQyBPTiBkdXJpbmcgc3VzcGVuZC4gQW5kIHNldAo+IGl0IHRvIGZhbHNlIHRvIGVu
c3VyZSBHRFNDIGlzIHR1cm5lZCBPRkYgZHVyaW5nIGNhYmxlIGRpc2Nvbm5lY3Qgb3IKPiBub24t
d2FrZXVwIHNjZW5hcmlvcy4KPgo+IENvLWRldmVsb3BlZC1ieTogUHJhc2hhbnRoIEsgPHByYXNo
YW50aC5rQG9zcy5xdWFsY29tbS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogUHJhc2hhbnRoIEsgPHBy
YXNoYW50aC5rQG9zcy5xdWFsY29tbS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogS3Jpc2huYSBLdXJh
cGF0aSA8a3Jpc2huYS5rdXJhcGF0aUBvc3MucXVhbGNvbW0uY29tPgo+IFNpZ25lZC1vZmYtYnk6
IEphZ2FkZWVzaCBLb25hIDxqYWdhZGVlc2gua29uYUBvc3MucXVhbGNvbW0uY29tPgoKUmV2aWV3
ZWQtYnk6IFVsZiBIYW5zc29uIDx1bGZoQGtlcm5lbC5vcmc+CgpLaW5kIHJlZ2FyZHMKVWZmZQoK
Cj4gLS0tCj4gIGRyaXZlcnMvdXNiL2R3YzMvZHdjMy1xY29tLmMgfCA0ICsrKysKPiAgMSBmaWxl
IGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2R3
YzMvZHdjMy1xY29tLmMgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtcWNvbS5jCj4gaW5kZXggODUw
ZTM3N2FhYWI2YmNhOGY0MTFmMGJiYjZmOGRkYTVkZThiYWZmYy4uMGI1MTRhNmIyODY5MTUwODA3
ZmZhZDI4ZWY0YzA0ZGE0MmJiNDA2NyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3VzYi9kd2MzL2R3
YzMtcWNvbS5jCj4gKysrIGIvZHJpdmVycy91c2IvZHdjMy9kd2MzLXFjb20uYwo+IEBAIC0xMyw2
ICsxMyw3IEBACj4gICNpbmNsdWRlIDxsaW51eC9rZXJuZWwuaD4KPiAgI2luY2x1ZGUgPGxpbnV4
L2ludGVyY29ubmVjdC5oPgo+ICAjaW5jbHVkZSA8bGludXgvcGxhdGZvcm1fZGV2aWNlLmg+Cj4g
KyNpbmNsdWRlIDxsaW51eC9wbV9kb21haW4uaD4KPiAgI2luY2x1ZGUgPGxpbnV4L3BoeS9waHku
aD4KPiAgI2luY2x1ZGUgPGxpbnV4L3VzYi9vZi5oPgo+ICAjaW5jbHVkZSA8bGludXgvcmVzZXQu
aD4KPiBAQCAtNDEwLDYgKzQxMSw3IEBAIHN0YXRpYyBpbnQgZHdjM19xY29tX3N1c3BlbmQoc3Ry
dWN0IGR3YzNfcWNvbSAqcWNvbSwgcG1fbWVzc2FnZV90IG1zZykKPiAgICAgICAgICAgICAgICAg
Zm9yIChpID0gMDsgaSA8IHFjb20tPm51bV9wb3J0czsgaSsrKQo+ICAgICAgICAgICAgICAgICAg
ICAgICAgIHFjb20tPnBvcnRzW2ldLnVzYjJfc3BlZWQgPSBkd2MzX3Fjb21fcmVhZF91c2IyX3Nw
ZWVkKHFjb20sIGkpOwo+ICAgICAgICAgICAgICAgICBkd2MzX3Fjb21fZW5hYmxlX2ludGVycnVw
dHMocWNvbSk7Cj4gKyAgICAgICAgICAgICAgIGRldl9wbV9nZW5wZF9zZXRfaHdtb2RlKHFjb20t
PmRldiwgdHJ1ZSk7Cj4gICAgICAgICB9Cj4KPiAgICAgICAgIHFjb20tPmlzX3N1c3BlbmRlZCA9
IHRydWU7Cj4gQEAgLTQyNiw2ICs0MjgsOCBAQCBzdGF0aWMgaW50IGR3YzNfcWNvbV9yZXN1bWUo
c3RydWN0IGR3YzNfcWNvbSAqcWNvbSwgcG1fbWVzc2FnZV90IG1zZykKPiAgICAgICAgIGlmICgh
cWNvbS0+aXNfc3VzcGVuZGVkKQo+ICAgICAgICAgICAgICAgICByZXR1cm4gMDsKPgo+ICsgICAg
ICAgZGV2X3BtX2dlbnBkX3NldF9od21vZGUocWNvbS0+ZGV2LCBmYWxzZSk7Cj4gKwo+ICAgICAg
ICAgaWYgKGR3YzNfcWNvbV9pc19ob3N0KHFjb20pICYmIHdha2V1cCkKPiAgICAgICAgICAgICAg
ICAgZHdjM19xY29tX2Rpc2FibGVfaW50ZXJydXB0cyhxY29tKTsKPgo+Cj4gLS0KPiAyLjU2LjEK
PgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5
Cg==
