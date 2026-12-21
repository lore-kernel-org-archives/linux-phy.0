Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE81606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 06:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KyGMv6Y7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAonejFw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdE5cI7U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0cpRLsJPFp3P9WNdnHWf5PdE9f7IB2pJuDfMWEXY/TA=; b=KyGMv6Y7hus2GTi2PRpiYPINse
	W5TAqmeg1Ad2lp+K6ATo9j3D1OnIX3ugXdqa0Xco7aFSc7YAZEHXFooV7QDTquO8zXPyd9SzD4ygG
	Yl0t73Hs4aMsmpGuY1XzVWpPL8nSYW02AXpQNBLhOcxam8oGjtX6NaQG0n8ibmY0nX878DA0sHvgk
	EMQGFYnpvNyRgvOqlPIYUeIB4EPKWLe/hRWKFad3rH5sjwzZX6Hy3z87YheP4I16aHxfELbQp6PeK
	q1MbkPKssLZRpe2Eog9xBZPEKUY0+8Vi+8XEvAMqDEtncyjFMSnheMpL+fJptZbum9Y6k5AKpFJ/+
	n09jOAmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWT3-00000007EqC-2LF4;
	Mon, 21 Dec 2026 06:01:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWT0-00000007Epk-46Xi
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 06:01:52 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aibG3351464
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 06:01:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=; b=ZAonejFwM989wlbJ
	gE2I443s4boUQIlQz12I96/5Ev/qXrNVCOnfcGzs2898XIn6QK5NcGl46iFQmsxO
	hiqrVT6cevD4BlTKnkhgF+aoX8qot5fUz5QGB+0MsgWLDOVjKTMf1uCckH67Qven
	utPYiByCn04g208ugUfO6EcN10+1RbECkm8pmUcw2IrZytODZhkI9F75F1snUjsr
	4Q7H2UPAcMW93xtlbW2Lx/JvPAusgil1syU9zavUnYKvS52QTN6d2z5j71PvmOmQ
	IZbmFUav2nHEn7fuvmUobNdF/C0w2w82Y20b7Ul7crD3/lWFp482D1IRDNf7m6zq
	z71RUQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0umv56-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 06:01:49 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-681e36bbeebso1864864d50.3
        for <linux-phy@lists.infradead.org>; Sun, 20 Dec 2026 22:01:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797832909; cv=none;
        d=google.com; s=arc-20260327;
        b=oNHQPtwmmOwmMC+b77kHVqhP7BlmapE9AmB35DNfdrDcN7NScgR9Q6/ShvaoeybZNL
         vQZrhcgx5YLe9xTJwMk9eU2yQY3grsZRO3SlZSxnD6ToE8q7cq+eMGV3s2+kTu2vazzq
         KOVtujqvM9y0nzubc2gAW1F3IQTQOWmw+64gNy7URg+o5vfAJS5hK58ThRhauRUyLsId
         x5G/uVg+GNZ0ACGTTkW5SIyDS1eFFriwHAeFgi+GZmcHiO01y8jxuxnESeg1D7LoPA0R
         w2wPXBd3zF5rQv7G2GFAHyyK9e8wkO+sCPsLHG+ssahAwJ0EDpXkZgxaIjoFgjBBc3Zb
         C55w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=;
        fh=zuEfNXLpW0eGHvHn0Kn100oSJ+IfMZiaRO9JY3quTvo=;
        b=D9BwgsJpwB94fggDJaDKGTRbMTfJLHOPw3sRYsNnH/lTbeyOLZxnQh5w8+z/6dJoG3
         I3CRpuPHqevReIYUVDVe9nkehQPJYbZXGkGqZiamikI0dxJ/rXVQyCkyquk5b82p++Zt
         O86qKEqLc8xaw9Sl7TPRDLyxMXtVwtb6pqUEqn42vzX0YlATAZu5eywGa0jJyR8DWm+G
         qnsL3ST9y6X/BbENJpGIQi9tlGAmhgs7+7dd783OvMB1xabFhChwMWxwjH6tctLqwNgt
         YTTc9JyjNLqX8mjQlIAWOek03GnhZRQzIS/fc97ZS6kwtZSrblE7DzBKeSv8XE1meYS6
         Pbtg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797832909; x=1798437709; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=;
        b=MdE5cI7Um0U/2teCf8j7XxaQ0to7yE0Fw5+a86rlnmI8cJXpuPrjyICacjD7t9Z+AE
         sItYT5MTV5VzxGo4JRBcLM79PgxFy/JdSBsOgeDTgjd32zYcVtdf3wbjcTX+GM+9bx7v
         yeeqY7lv1mJiBRJBQAJrWeT8x7Gfuw1KoT/Os2Mu4Y70o4Pr1FGg1Y8y6UVOJ06/InnA
         B9+daRUR0zBb3X7mLEvDT0BqpeqtSi84kML306x7umc+kT5jKVBS9aE1peaTeS8iwRa8
         D+3e5RwaEl6MMECQkpzUP/1BlaYAwVA3qGR+QqU3N5hQotdPuPMfCDUq0kg9fqZw76QH
         vGTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832909; x=1798437709;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QoyT75qRAHK+GzAC8t/lGQ8vL6JwfuOFasvqwOxeQyc=;
        b=wZvHzxSvtEihZlsXrw8tM1oWNzUEHRHyEjBWWPYzmORO2hdWcP0ZkVMcOPhAY/OcfB
         WraLpx6LNAX3bzsilWxxqaLpX4oJn7DwG+1pLFP9RQd4Oa2PgXhRzBBCWfE05vL9F4Fr
         5QiRPO8dmWq5ksuczEUYgRbHx/dt4onw4+US5dGh8AtDB1oiQad0+g7iCHc72QNmOGyL
         kFhFLyOTTrtPdVFbweimJRSVxJMHxQg2+AomZhIjYjDiyfUMzshmP2Yr2Vi3yyjvVQ2T
         GHHR5QpltS0hs/3NpZwdnMC8EmtdDEs4yTPS9uwj2he0+/NuE2hHfhGD0NtXfyB9ONdl
         3bgQ==
X-Gm-Message-State: AB4q+uH87k8R/8qUo/8lCNXJAcN+uU/yJsaOYAgaRvrzjMpcdCnDIA3K
	g8CQkgQdY1dEIEPTpbWzVvhtcsfncne/uOhmOkda7MX6fPeQQ+F+6YCyRlXW4yS6K5/OHBNYdEu
	sfbH8w0Unx1jg3UdS/reYtGWM8vNVB6CoCkF3dkCgNeeQOC/vYWQQpqqzi3kr3f+lAkRaRKOK9M
	cc+JT4RjF2wtCjhTNA/6MK+rXNE0AykDM+6mxHRIY5yzs=
X-Gm-Gg: AZFdTZf4iIVau+tHzsJuO1I33hzDzpSq0v0RNp7QdE0VdJuQS9G15RIECQv9w+jtTDh
	fqQDaoLkkLYNs6+ocJ2vAAFNVCxrJodgHM//nUXdnHkzLNGKz7x+KcGZNG9AAcWSMSnCTiLDORJ
	CjYU6WOkasnzDI34TzJcaWfYC6SJwL/wTqmSi7XnEYtcJVROcNhtYqH4wnOR4i6ovTw6gy
X-Received: by 2002:a05:690e:4406:20b0:680:5852:e1f9 with SMTP id 956f58d0204a3-681da664cdamr1455547d50.99.1797832909000;
        Sun, 20 Dec 2026 22:01:49 -0800 (PST)
X-Received: by 2002:a05:690e:4406:20b0:680:5852:e1f9 with SMTP id
 956f58d0204a3-681da664cdamr1455533d50.99.1797832908520; Sun, 20 Dec 2026
 22:01:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
 <20261218-qcom-sgmii-scmi-sa8797p-v1-2-c16e2ca405b7@oss.qualcomm.com> <sashiko-outbox-276961@kernel.org>
In-Reply-To: <sashiko-outbox-276961@kernel.org>
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:01:37 +0800
X-Gm-Features: Aa3M54qXl8jU88f-1iAIE2ETNaViILfJalaRLYyqHqPGkW7rL38SW4QC15eVG_A
Message-ID: <CALEwO==jkNXg=SBs+mhy1amU5y7jNDZkbJDzS96_XZNkgOLHzw@mail.gmail.com>
Subject: Re: [PATCH 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com, Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX0FT4dAS7q8wR
 y2yn0IqnzsmTsPRtrVdjhitF7YWRaFMBGZYg5aodBPiDZGyTCRp115IC4bbgNluGhyC1rntgEU5
 //nkKT0dlxIQjwPuSza3hFqgds5t+O4bLr2fJj2P3r/r9kYsxvW56gHjs0adNKu7JphSmgLGRqs
 1sCKjCVlU8KSxnr8YlJbCwgYKpXmeEyjLzLBoRk/06yIxaQq0ulmYbh4G6evmoJ73DW1WyiJX5b
 CLeDv+GOzJkK0eOQ0YP8XY8Vovr2585AK1P7eTKt1jF+JdZpZe29lyIbTF82xmH1w0NWfVe9Kh1
 J5wp0TfArhTENPSf4xiV59sPFxCqXMHRNiByTxG4p+PINts5+Ehf4ps4/MGB8CWQ5C31hcfUYoZ
 f4TMdPrSLXWp/G/v5VagojA2Ou0wlB0h2fOaW6X4AJ2GiStc8O7OMAQ7Dd3nNAUyq5p1mIrnPSP
 TqIkUR2xfpvLVhgFRVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX7sLiSLKnazF4
 EJVxH6khCxLgTYfAzDpwcenRA771bSGEB9gOCEiIp6L4b5BSAUWrVgoesISmSdimD6r9rhyLNff
 0fo9MEMdpE9cDyHfhzAvovAgYGxzBi4=
X-Proofpoint-ORIG-GUID: Q1eOhB_JCC2k1htj-O3WRuyfIo6fwVKR
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b28c0cd cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=IkhkbUSWLHfydMOrys0A:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-GUID: Q1eOhB_JCC2k1htj-O3WRuyfIo6fwVKR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210016
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_220151_168128_2CB0701F 
X-CRM114-Status: GOOD (  30.92  )
X-Spam-Score: -1.5 (-)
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgNDowMOKAr1BNIDxzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
PiB3cm90ZToKPgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkg
cmV2aWV3IGZvdW5kIDIgcG90ZW50aWFsCj4gaXNzdWVzIHRvIGNvbnNpZGVyOgo+IC0gW01lZGl1
bV0gcGh5OiBxY29tOiBxY29tX2R3bWFjX3NnbWlpX3BoeV9zY21pX3Bvd2VyX29mZigpIGxlYXZl
cyBnZW5wZAo+ICAgdm90ZSBzZXQKPiAtIFtMb3ddIHBoeTogcWNvbTogbWlzc2luZyBkZXYtPnBt
X2RvbWFpbiBjaGVjayBpbgo+ICAgcWNvbV9kd21hY19zZ21paV9waHlfc2NtaV9wcm9iZSgpCj4g
LS0KPgo+IGNvbW1pdCBhNDlmNDRmZmEyZWMyNDE1ZWNkNTI5NTYzM2E3Y2JmNzgyYjQzMDkzCj4g
QXV0aG9yOiBKaWNoYW8gWmh1IDxqaWNoYW8uemh1QG9zcy5xdWFsY29tbS5jb20+Cj4KPiBwaHk6
IHFjb206IHNnbWlpLWV0aC1zY21pOiBzd2l0Y2ggZnJvbSBPUFAgdG8gcGVyZm9ybWFuY2UgZG9t
YWlucwo+Cj4gVGhpcyBjb21taXQgcmVwbGFjZXMgdGhlIE9QUCBBUEkgaW4gdGhlIFF1YWxjb21t
IFNDTUkgU0dNSUkgUEhZIGRyaXZlcgo+IHdpdGggdGhlIGdlbnBkIHBlcmZvcm1hbmNlIGRvbWFp
biBBUEkgc28gbXVsdGktZG9tYWluIFNvQ3MgY2FuIGJlCj4gc3VwcG9ydGVkLiAgSXQgYWxzbyBh
ZGRzIHBvd2VyX29uKCkgYW5kIHBvd2VyX29mZigpIG9wcyB0aGF0IGFwcGx5IHRoZQo+IHN0b3Jl
ZCBzcGVlZCBsZXZlbCBhbmQgbG93ZXIgaXQgdG8gU1BFRURfMTAgd2hlbiBwb3dlcmVkIG9mZi4K
Pgo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXNnbWlpLWV0
aC1zY21pLmMgYi9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1zZ21paS1ldGgtc2NtaS5j
Cj4gPiBpbmRleCA4MWJlZDU3MDJiYzE3Li44ZDkyMThkOTU2OGRlIDEwMDY0NAo+ID4gLS0tIGEv
ZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tc2dtaWktZXRoLXNjbWkuYwo+ID4gKysrIGIv
ZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tc2dtaWktZXRoLXNjbWkuYwo+Cj4gWyAuLi4g
XQo+Cj4gPiArc3RhdGljIGludCBxY29tX2R3bWFjX3NnbWlpX3BoeV9zY21pX3Bvd2VyX29mZihz
dHJ1Y3QgcGh5ICpwaHkpCj4gPiArewo+ID4gKyAgICAgc3RydWN0IHFjb21fZHdtYWNfc2dtaWlf
cGh5X3NjbWkgKnByaXYgPSBwaHlfZ2V0X2RydmRhdGEocGh5KTsKPiA+ICsgICAgIHN0cnVjdCBk
ZXZpY2UgKmRldiA9IHBoeS0+ZGV2LnBhcmVudDsKPiA+ICsgICAgIGludCByZXQ7Cj4gPiArCj4g
PiArICAgICByZXQgPSBkZXZfcG1fZ2VucGRfc2V0X3BlcmZvcm1hbmNlX3N0YXRlKHByaXYtPnBk
cy0+cGRfZGV2c1twcml2LT5hY3RpdmVfcGRfaWR4XSwKPiA+ICsgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgUUNPTV9TR01JSV9QSFlfU0NNSV9NSU5fUEVSRl9M
RVZFTCk7Cj4gPiArICAgICBpZiAocmV0KQo+ID4gKyAgICAgICAgICAgICBkZXZfZXJyKGRldiwg
ImZhaWxlZCB0byBkcm9wIHZvdGUgb24gZG9tYWluICV1OiAlZFxuIiwKPiA+ICsgICAgICAgICAg
ICAgICAgICAgICBwcml2LT5hY3RpdmVfcGRfaWR4LCByZXQpOwo+ID4gKwo+ID4gKyAgICAgcG1f
cnVudGltZV9wdXRfc3luYyhkZXYpOwo+ID4gKwo+ID4gKyAgICAgcmV0dXJuIDA7Cj4gPiArfQo+
Cj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gRG9lcyBxY29tX2R3bWFjX3NnbWlpX3BoeV9zY21pX3Bv
d2VyX29mZigpIGxlYXZlIGEgbm9uLXplcm8gZ2VucGQKPiBwZXJmb3JtYW5jZSBzdGF0ZSB2b3Rl
IGFjdGl2ZSBvbiB0aGUgZG9tYWluPwo+Cj4gQmVjYXVzZSB0aGUgdm90ZSBpcyBub3QgY2xlYXJl
ZCB0byAwIGFmdGVyIGxvd2VyaW5nIHRvIFNQRUVEXzEwLAo+IGdlbnBkX3J1bnRpbWVfc3VzcGVu
ZCgpIHNhdmVzIFNQRUVEXzEwIGluIHJwbV9wc3RhdGUuICBFdmVyeSBsYXRlciBydW50aW1lCj4g
cmVzdW1lIHJlc3RvcmVzIGl0IGFuZCBzZW5kcyBhIHJlZHVuZGFudCBTQ01JIGxldmVsX3NldCBy
ZXF1ZXN0LCBpbmNsdWRpbmcKPiBvbiBpbmFjdGl2ZSBkb21haW5zIGluIG11bHRpLWRvbWFpbiBj
b25maWd1cmF0aW9ucy4KPgo+IFdpdGggdGhlIGRldm0gY2xlYW51cCBhY3Rpb24gcmVtb3ZlZCwg
ZHJpdmVyIHVuYmluZCBjYW4gYWxzbyBsZWF2ZQo+IGdlbnBkLT5wZXJmb3JtYW5jZV9zdGF0ZSBv
cnBoYW5lZCBpZiBydW50aW1lIHN1c3BlbmQgaGFzIG5vdCBjb21wbGV0ZWQKPiBiZWZvcmUgcG1f
cnVudGltZV9kaXNhYmxlKCksIGFzIGdlbnBkX2Rldl9wbV9kZXRhY2goKSBvbmx5IGRyb3BzCj4g
ZGVmYXVsdF9wc3RhdGUgYW5kIGRvZXMgbm90IHJlLWV2YWx1YXRlIHRoZSBkb21haW4gc3RhdGUg
b24gcmVtb3ZhbC4KPgo+IFNpbmNlIHNjbWlfcGRfc2V0X3BlcmZfc3RhdGUoKSByZXR1cm5zIDAg
d2l0aG91dCBtZXNzYWdpbmcgZmlybXdhcmUgZm9yCj4gc3RhdGUgMCwgY2xlYXJpbmcgdGhlIHZv
dGUgdG8gMCBoZXJlIGFuZCB2aWEgYSBkZXZtIGFjdGlvbiB3b3VsZCBhdm9pZAo+IGJvdGggaXNz
dWVzLgo+CgpZZXMsIHBvd2VyX29mZigpIG9ubHkgbG93ZXJzIHRoZSB2b3RlIHRvIFNQRUVEXzEw
IGFuZCBkb2Vzbid0IGNsZWFyCml0LCBzbyBydW50aW1lIHJlc3VtZSByZXN0b3JlcyBpdC4gU2Ft
ZSBpc3N1ZSBhcyBpbiBwYXRjaCAzLCBhbmQgSSdsbApmaXggaXQgaW4gdjIgYnkgY2xlYXJpbmcg
dGhlIGdlbnBkIHZvdGUgdG8gMCBpbiBwb3dlcl9vZmYoKSBhZnRlcgpsb3dlcmluZyB0aGUgbGV2
ZWwuCgpBcyBmb3IgdGhlIGRldm0gYWN0aW9uLCBJIGRvbid0IHRoaW5rIGl0J3MgbmVlZGVkLiBU
aGUgZHJpdmVyIG9ubHkKdm90ZXMgd2hpbGUgdGhlIFBIWSBpcyBwb3dlcmVkIG9uLiBzZXRfbW9k
ZSgpIGp1c3Qgc3RvcmVzIHRoZSBsZXZlbAp3aGlsZSB0aGUgUEhZIGlzIG9mZiwgc28gaWYgcHJv
YmUgZmFpbHMgdGhlIHZvdGUgaXMgc3RpbGwgMC4gV2l0aCB0aGUKZml4IGFib3ZlLCBwb3dlcl9v
ZmYoKSBsZWF2ZXMgdGhlIHZvdGUgYXQgMCBldmVuIGlmIHJ1bnRpbWUgc3VzcGVuZApoYXNuJ3Qg
aGFwcGVuZWQgeWV0LiBBbmQgb24gdW5iaW5kLCB0aGUgInBoeXMiIGRldmljZSBsaW5rIGNyZWF0
ZWQgYnkKZndfZGV2bGluayB1bmJpbmRzIHRoZSBjb25zdW1lciBmaXJzdCwgd2hpY2ggcG93ZXJz
IHRoZSBQSFkgb2ZmLiBTbwp0aGVyZSdzIG5vdGhpbmcgbGVmdCB0byBjbGVhciwgYW5kIHNpbmNl
IDAgbmV2ZXIgcmVhY2hlcyB0aGUgZmlybXdhcmUsCmEgZGV2bSBhY3Rpb24gd291bGRuJ3QgY2hh
bmdlIGFueXRoaW5nIHRoZXJlIGFueXdheS4KCj4gWyAuLi4gXQo+Cj4gPiArICAgICBpZiAoY2Zn
LT5udW1fcGRzID09IDEpIHsKPiA+ICsgICAgICAgICAgICAgLyoKPiA+ICsgICAgICAgICAgICAg
ICogVGhlIGRldmljZSBjb3JlIGhhcyBhbHJlYWR5IGF0dGFjaGVkIHRoZSBzaW5nbGUgcGVyZm9y
bWFuY2UKPiA+ICsgICAgICAgICAgICAgICogZG9tYWluIGJlZm9yZSBwcm9iZS4gV3JhcCBpdCBz
byB0aGUgcmVzdCBvZiB0aGUgZHJpdmVyIGNhbgo+ID4gKyAgICAgICAgICAgICAgKiBhbHdheXMg
YWRkcmVzcyB0aGUgYWN0aXZlIGRvbWFpbiB0aHJvdWdoIHBkcy0+cGRfZGV2c1tdLgo+ID4gKyAg
ICAgICAgICAgICAgKi8KPiA+ICsgICAgICAgICAgICAgcHJpdi0+cGRzID0gZGV2bV9remFsbG9j
KGRldiwgc2l6ZW9mKCpwcml2LT5wZHMpLCBHRlBfS0VSTkVMKTsKPiA+ICsgICAgICAgICAgICAg
aWYgKCFwcml2LT5wZHMpCj4gPiArICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIC1FTk9NRU07
Cj4gPiArCj4gPiArICAgICAgICAgICAgIHByaXYtPnBkcy0+cGRfZGV2cyA9IGRldm1fa2NhbGxv
YyhkZXYsIDEsIHNpemVvZigqcHJpdi0+cGRzLT5wZF9kZXZzKSwKPiA+ICsgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEdGUF9LRVJORUwpOwo+ID4gKyAgICAg
ICAgICAgICBpZiAoIXByaXYtPnBkcy0+cGRfZGV2cykKPiA+ICsgICAgICAgICAgICAgICAgICAg
ICByZXR1cm4gLUVOT01FTTsKPiA+Cj4gPiAtICAgICByZXQgPSBkZXZtX2FkZF9hY3Rpb25fb3Jf
cmVzZXQoZGV2LCBxY29tX2R3bWFjX3NnbWlpX3BoeV9zY21pX2Ryb3BfbGV2ZWwsIGRldik7Cj4g
PiArICAgICAgICAgICAgIHByaXYtPnBkcy0+cGRfZGV2c1swXSA9IGRldjsKPiA+ICsgICAgICAg
ICAgICAgcHJpdi0+cGRzLT5udW1fcGRzID0gMTsKPiA+ICsgICAgIH0gZWxzZSB7Cj4KPiBbU2V2
ZXJpdHk6IExvd10KPiBTaG91bGQgdGhpcyBicmFuY2ggY2hlY2sgdGhhdCBkZXYtPnBtX2RvbWFp
biBpcyBub24tTlVMTD8KPgo+IElmIHBvd2VyLWRvbWFpbnMgaXMgb21pdHRlZCBvciBoYXMgbW9y
ZSB0aGFuIG9uZSBlbnRyeSBpbiBEVCwKPiBnZW5wZF9kZXZfcG1fYXR0YWNoKCkgcmV0dXJucyAw
IHdpdGhvdXQgYXR0YWNoaW5nIGEgZG9tYWluLiAgUHJvYmUgdGhlbgo+IHN1Y2NlZWRzIGluc3Rl
YWQgb2YgZmFpbGluZyBsaWtlIHRoZSBlbHNlIGJyYW5jaCwgbGVhdmluZyBhIFBIWSBwcm92aWRl
cgo+IHRoYXQgZmFpbHMgZXZlcnkgcGh5X3Bvd2VyX29uKCkgd2l0aCAtRU5PREVWLgo+CgpSaWdo
dCwgSSBtaXNzZWQgdGhhdCB3aGVuIEkgZHJvcHBlZCB0aGUgT1BQIGNvdW50IGNoZWNrLiBJJ2xs
IGFkZCBhCmRldi0+cG1fZG9tYWluIGNoZWNrIGluIHYyIGFuZCBmYWlsIHByb2JlIHdpdGggLUVO
T0RFVi4KCkJlc3QgUmVnYXJkcywKSmljaGFvIFpodQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxp
c3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
