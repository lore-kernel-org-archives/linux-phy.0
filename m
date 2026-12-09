Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF0B606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mjhseBwY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5T1so6K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o+hJmOYjcYpAfqP58hn3TO9pzQd4oNNFcL+CMADz7JQ=; b=mjhseBwYB00mrO4OsDrnnhsNwS
	Z54RYZYQxmFy7q09KWmMlVrJv26MgbiZ5p+JJ3/Y3o3DqWXCWxb4TiKMjg4uz0EAY9MpVMF2ADIjV
	KO/K2PuVkm/fe7wEXe0aAOaiX9Z+MzLvTy8093ERt20JGaDKtvN8gDSOpZSB+uUL32VgbgOEOProt
	s/NdqlxIt6xaU1G4jQFEtqRTl4qhb+nYFbsbP+ysZRQtxXh/mHb4Rgz73e5S06tSZTFMilVbKjRUs
	L/AmHcuwBNWqLK1omu8RIs+EePWyAUaXZjVc6OVvbiEfQIVSxzTwqz8vFduSgSZvu5bwVA2vuUT7u
	dvLT9viA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG1V-0000000BtBk-2u5R;
	Wed, 09 Dec 2026 11:39:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG1U-0000000BtB6-0r49
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:39:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C3BA24233B;
	Wed,  9 Dec 2026 11:39:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC8A01F0092B;
	Wed,  9 Dec 2026 11:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816387;
	bh=GAWo1cHB2///hZyzb4sAOjdw+Q8BGSxC+f4Gjgqv/EU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W5T1so6K32dB956YgsXJQ3qHDXmAFVD20hdj1UXy4H/miuU/lZxBXqiEsRCZsD3xk
	 bPf3eKE2qVlk/YteQZ+fV4Z5MCaa4hq3JQT74jMI3RqYGp3WThvVUh5V7OnmXhUmwg
	 p5utOK0GCQxXz6rmKGim1QDu/aczwq370mVMhT9M+bqdVada3rZAuNCML4YwZ+dKq8
	 hgmFnANs+W7P+mZDwlvUbNdcpptz/j0NMY7j7SiWUj/PFlbEqK4OcMJin6LsjKkSuK
	 0kHoOh2Za7V35sgpFCdnrkhHMAODOGlpRtDNiBQZpkC/ES65KdNWolp3Z8AvhhZ/Rt
	 iCfrPas89ErPA==
Message-ID: <sashiko-outbox-258605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] arm64: dts: qcom: monaco: Add refgen supply for
 PCIe PHYs
To: "Qiang Yu" <qiang.yu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-3-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
 <20261209-8300_8775_refgen_1208-v3-3-5ec36ece6dc6@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:39:45 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czogcWNvbTog
bW9uYWNvOiBwY2llMV9waHkgbWlzbWF0Y2hlcyByZWZnZW4tc3VwcGx5CiAgc2NoZW1hIHJ1bGUK
LS0KCmNvbW1pdCA0ZDM2MzdlY2E2ZmVjOWE2ZjFjYTQ5MDNmZjdhOTJkZmVjYzg5YjY0CkF1dGhv
cjogWml5dWUgWmhhbmcgPHppeXVlLnpoYW5nQG9zcy5xdWFsY29tbS5jb20+Cgphcm02NDogZHRz
OiBxY29tOiBtb25hY286IEFkZCByZWZnZW4gc3VwcGx5IGZvciBQQ0llIFBIWXMKClRoaXMgY29t
bWl0IGFkZHMgdGhlIHJlZmdlbi1zdXBwbHkgcHJvcGVydHkgdG8gYm90aCBQQ0llIFBIWSBub2Rl
cyBpbgptb25hY28uZHRzaSBzbyB0aGUgUEhZIGRyaXZlciBjYW4gZXhwbGljaXRseSB2b3RlIGZv
ciB0aGUgcmVmZ2VuIHJlZ3VsYXRvci4KCj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9k
dHMvcWNvbS9tb25hY28uZHRzaSBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9tb25hY28uZHRz
aQo+IGluZGV4IGE0OTQzY2JjYzk2YzcuLmQwOWNhMWMzY2FhNTkgMTAwNjQ0Cj4gLS0tIGEvYXJj
aC9hcm02NC9ib290L2R0cy9xY29tL21vbmFjby5kdHNpCj4gKysrIGIvYXJjaC9hcm02NC9ib290
L2R0cy9xY29tL21vbmFjby5kdHNpCgpbIC4uLiBdCgo+IEBAIC0yNjgxLDYgKzI2ODMsOCBAQCBw
Y2llMV9waHk6IHBoeUAxYzE0MDAwIHsKPiAgCj4gIAkJCSNwaHktY2VsbHMgPSA8MD47Cj4gIAo+
ICsJCQlyZWZnZW4tc3VwcGx5ID0gPCZyZWZnZW4+Owo+ICsKPiAgCQkJc3RhdHVzID0gImRpc2Fi
bGVkIjsKPiAgCQl9OwoKW1NldmVyaXR5OiBMb3ddCkRvZXMgcGNpZTFfcGh5IG1hdGNoIHRoZSBy
ZWZnZW4tc3VwcGx5IHNjaGVtYSByZXF1aXJlbWVudCBhZGRlZCBlYXJsaWVyIGluCnRoaXMgc2Vy
aWVzPwoKcGNpZTFfcGh5IG9ubHkgZGVjbGFyZXMgInFjb20sc2E4Nzc1cC1xbXAtZ2VuNHg0LXBj
aWUtcGh5Iiwgd2hlcmVhcyBjb21taXQKImR0LWJpbmRpbmdzOiBwaHk6IHFjb20sc2M4MjgweHAt
cW1wLXBjaWUtcGh5OiBBZGQgdmRkYS1yZWZnZW4gYW5kIHJlZmdlbgpzdXBwbHkgcHJvcGVydGll
cyIgcmVxdWlyZXMgcmVmZ2VuLXN1cHBseSBmb3IKInFjb20scWNzODMwMC1xbXAtZ2VuNHg0LXBj
aWUtcGh5IiAoYWxzbyBtaXNzaW5nIGZyb20gaXRzIGNvbXBhdGlibGUgZW51bSkuCgpBcyBhIHJl
c3VsdCwgZHRic19jaGVjayBuZXZlciBlbmZvcmNlcyByZWZnZW4tc3VwcGx5IG9uIHBjaWUxX3Bo
eSBhbmQgdGhhdApiaW5kaW5nIHJ1bGUgaXMgZGVhZCBzY2hlbWEuICBBZGRpbmcgInFjb20scWNz
ODMwMC1xbXAtZ2VuNHg0LXBjaWUtcGh5Igood2l0aCAicWNvbSxzYTg3NzVwLXFtcC1nZW40eDQt
cGNpZS1waHkiIGFzIGZhbGxiYWNrKSB0byB0aGUgYmluZGluZyBhbmQKdXNpbmcgaXQgb24gcGNp
ZTFfcGh5IHdvdWxkIGFsaWduIHRoZW0gd2l0aG91dCBhZmZlY3RpbmcgU0E4Nzc1cC4KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEy
MDktODMwMF84Nzc1X3JlZmdlbl8xMjA4LXYzLTAtNWVjMzZlY2U2ZGM2QG9zcy5xdWFsY29tbS5j
b20/cGFydD0zCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1waHkK
