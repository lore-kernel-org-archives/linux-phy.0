Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E66606A33C
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KY4vL8lc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvH/aB8V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WxUXO0LDo0xxi/V6LnGR2LPwMaRe3kbYZTJsv7XcRUU=; b=KY4vL8lcC5Kj1mSc8Ls9nd83iL
	M8yIQWYEGmUXOLhWiZoepcKgzgsD1DPUarEPqvieUbwvH31mFizI+2HBSjfr+ry7ZB676Rg4760hu
	AMa5Qd2c1w9iyB1zDoozR5WZuEuZlFVSfJi6fl47/Lnk/Xkv41axZz0ESnzZP7C7Q6pePTdbgAoFp
	1htdt+S+w2ZvMC1FDmtmLxUwhGf74BT/qda+LDp6Ixuki72/jYF7uP2PfeUEJVvG4ZRWjS0/rsyVf
	D192SPvFeO5M7CdzQ0J2fR0xFGFaFMIi9fYxwSPyYeElnS6H7eJyyTte0ppUU47/2iJTCQeU59kSH
	g5oN3CXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXjI-0000000BPco-3UNF;
	Tue, 15 Dec 2026 18:58:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXjH-0000000BPci-1I5b
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:58:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F394E43250;
	Tue, 15 Dec 2026 18:58:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C2401F00936;
	Tue, 15 Dec 2026 18:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361106;
	bh=9JFvBNgHOPz1vD9ct3sSrRfKnAnXLwDOeowBIZ4DjnA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YvH/aB8VafPMMLG3KMMcWo59QL6htSOzEQWFhgKz/QqqUhHHf/hxCi1Koq++N8gu1
	 MyjFPJVZl5eMUUq6OAp0j02rZyfTLPbd/F3GcxG2gf0nqFumfl00h27YmRJGGEh97m
	 0eWwYYU2yoMcmkWM8E0GOeKBmjRvScRaivCe1ZL9HdY9RXwb/I5QKr1qMxyeowaVV+
	 14NpN46s5wxQwuIV++QunbTXmBadAajmwYGvduIQG2A5FzJe2mSty6ks11+XA6pTJU
	 Lwf/qb1KIz5d9gjEVyFjWODzKWSOXC8BbcjE8NDFzKOsPrHuwAQAhALzIu0PQhvGs1
	 IJf6o1gEon3Rw==
Message-ID: <sashiko-outbox-271293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/8] phy: qcom-usb-hsic: do not run the sleep
 calibration clock
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb-hsic-v2-4-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-4-f0ecf46d43bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 18:58:26 +0000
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tLXVzYi1oc2lj
OiBtaXNzaW5nIEZpeGVzIHRyYWlsZXIgZm9yIGNhbF9zbGVlcCBjbG9jawogIGZpeAotLQoKY29t
bWl0IDE3NjY2OTQxYjU0OWI0MWE5NDk1YWRlZjU3MzJmNWE3Mjc2MGY4ODgKQXV0aG9yOiBEbWl0
cnkgQmFyeXNoa292IDxkbWl0cnkuYmFyeXNoa292QG9zcy5xdWFsY29tbS5jb20+Cgo+IHBoeTog
cWNvbS11c2ItaHNpYzogZG8gbm90IHJ1biB0aGUgc2xlZXAgY2FsaWJyYXRpb24gY2xvY2sKPgo+
IFdpdGggdGhlIGNhbF9zbGVlcCAoMzIga0h6IElPIGNhbGlicmF0aW9uIHNsZWVwKSBjbG9jayBy
dW5uaW5nLCB0aGUKPiBIU0lDIFBIWSBlbmdhZ2VzIGl0cyBzbGVlcCBjYWxpYnJhdGlvbjogdGhl
IHN0cm9iZS9kYXRhIHBhZAo+IGNhbGlicmF0aW9uIGNvbnZlcmdlcyB0byBkaWZmZXJlbnQgdmFs
dWVzIHRoYW4gd2l0aCB0aGUgYWN0aXZlCj4gY2FsaWJyYXRpb24gYWxvbmUsIEhTSUNfQ0ZHIHJl
cG9ydHMgdGhlIHNsZWVwIGNhbGlicmF0aW9uIHN0YXRlLCBhbmQKPiB0aGUgcG9ydCBubyBsb25n
ZXIgZGV0ZWN0cyBhIGRldmljZSBjb25uZWN0IC0gYW4gb25ib2FyZCBIU0lDIGh1Ygo+IHNpZ25h
bGxpbmcgaXRzIGF0dGFjaCBhZnRlciByZXNldCBpcyBuZXZlciBzZWVuIChvYnNlcnZlZCBvbiB0
aGUKPiBBUFE4MDc0IERyYWdvbmJvYXJkIGFnYWluc3QgaXRzIFVTQjQ2MDQgaHViLCBieSBjb21w
YXJpbmcgdGhlIFVMUEkKPiByZWdpc3RlciBzdGF0ZSBhZ2FpbnN0IHRoZSB2ZW5kb3Iga2VybmVs
LCB3aGljaCBuZXZlciBlbmFibGVzIHRoaXMKPiBjbG9jazogd2l0aCBjYWxfc2xlZXAgZW5hYmxl
ZCBVTFBJIEhTSUNfQ0ZHIHJlYWRzIDB4YWIgYW5kIHRoZSBwYWQKPiByZWdpc3RlcnMgMHgwZi8w
eDBkLCB3aXRob3V0IGl0IDB4YTkgYW5kIDB4MTAvMHgxMCwgbWF0Y2hpbmcgdGhlCj4gd29ya2lu
ZyB2ZW5kb3IgY29uZmlndXJhdGlvbikuCj4KPiBTdG9wIHJlcXVlc3RpbmcgYW5kIGVuYWJsaW5n
IHRoZSBjYWxfc2xlZXAgY2xvY2suCj4KPiBSZXZpZXdlZC1ieTogS29ucmFkIER5YmNpbyA8a29u
cmFkLmR5YmNpb0Bvc3MucXVhbGNvbW0uY29tPgo+IFJldmlld2VkLWJ5OiBNYW5pdmFubmFuIFNh
ZGhhc2l2YW0gPG1hbml2YW5uYW4uc2FkaGFzaXZhbUBvc3MucXVhbGNvbW0uY29tPgo+IFNpZ25l
ZC1vZmYtYnk6IERtaXRyeSBCYXJ5c2hrb3YgPGRtaXRyeS5iYXJ5c2hrb3ZAb3NzLnF1YWxjb21t
LmNvbT4KCltTZXZlcml0eTogTG93XQpUaGlzIGZpeGVzIGEgYnVnIHdoZXJlIGVuYWJsaW5nIHRo
ZSBjYWxfc2xlZXAgY2xvY2sgYnJlYWtzIEhTSUMgZGV2aWNlCmRldGVjdGlvbiwgaW50cm9kdWNl
ZCB3aGVuIHRoZSBkcml2ZXIgd2FzIGFkZGVkLiAgU2hvdWxkIHRoaXMgaW5jbHVkZToKCiAgRml4
ZXM6IDYwNWI4NjUyZjdmMCAoInBoeTogQWRkIHN1cHBvcnQgZm9yIFF1YWxjb21tJ3MgVVNCIEhT
SUMgcGh5IikKCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMv
cGF0Y2hzZXQvMjAyNjEyMTUtbXNtODk3NC11c2ItaHNpYy12Mi0wLWYwZWNmNDZkNDNiYkBvc3Mu
cXVhbGNvbW0uY29tP3BhcnQ9NAoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcGh5Cg==
