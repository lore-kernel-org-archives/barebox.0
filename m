Delivery-date: Wed, 16 Dec 2026 10:58:41 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdlmT-002WJk-12
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:58:41 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id C7A03201A7F
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:58:40 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=2BhYQGG9;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=K+ziwbm1;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797415121;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=diIf5R3UpqSq+KJcRjyNPMNgCGRUuL/6BuFmMWUMlVI=;
	b=GrWtn+TBIM6RtRERTDr5FfBBEZ9Z02z1KRZ7q7NEcV2EOMHRzYjAcmY3O7VF++TYRRyK7W
	tdRckPb23wo3/L+Rcs8OBbgI7DuAlmZaTQfI+pJ6whCB7ZSMeEEsD38NNh2bKK4ot2kaBu
	TRiWGeQK/l06q4ez8XOcnbNwJN+zgLGGXbxND6nAn66Ugv0yQY6j+8UEqqJOem1raEv/VG
	oqPnbERYvsZROU6OUD5AuKtpkUOxvgv66+woNo9J3tsx4TxFjvq9zlneB6f1rR7yhRfgAe
	REtdYW+Xk+5GRei6g0aHeNDqLFSfnwv/2n2kym5E+JqDHpcyiUsEzqxdm4cTWg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=2BhYQGG9;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=K+ziwbm1;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797415121; a=rsa-sha256;
	cv=pass;
	b=Z1pfsbNPnCGh6SsQ0nLL0mBXKRc3CZNHyAMhJmq9BCjFq+14a6zIhbygjwG+oIXO5tuOTK
	jADn6lDhToUNdXaK4+9BQWg/zstm+g82f4F0+Bh0dG9vkfsW5UR+VWwWU1F0s2iNePxbHB
	w+A7QpT/VKZAl3PE5Ov+9Fqw0xnRgKnWqOB3lWAGaiH+4/JynwNacdAbBh1gGLP667/ICH
	VEHOxh3l8yHK5b60gQI95SS3OEIFqokXuEuUujXebIMa9axSYfsPXwTYMhARqAubA52zaD
	7S/Ch+xZPz81CdfTHBCUYiHmjsrIhICV0IIVkoRUc7IKShvxC61sZI9TDSUwIw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=diIf5R3UpqSq+KJcRjyNPMNgCGRUuL/6BuFmMWUMlVI=; b=2BhYQGG9rzXtWy
	9BDdPKvUlBF3/32p0+t6pb4eDnPFVjT0EIFiAewlCDj2T7Jkw0tN8sLj/Gagl5xWQsTVK4ZYZgiI6
	xGqPfaKkTOfYD/H1NFNOyX+p03kxsgTZHu2CjZ60Uz6vdlUi0d24fHjUS4EzGnLEm0KNmiSDpG4sl
	laXy6bAJxJmYt+dWnbPZpGltuoQ54cSFz1Y59Ravj6sVhWO4abG/NkOBa1YwgUWMHr56Ph7PQDyy2
	+/T5mLXBr2tSxpg8fZZirk/cVjWYZ613H1T6vtz+OEuXExGglQcEj75cQY1nAojjJTbTLjgvmotNW
	7HyPe5fi9NSACs7Yp8ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdllW-0000000DG1o-1ZLL;
	Wed, 16 Dec 2026 09:57:42 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdllT-0000000DG0u-0gQ3
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:57:41 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-170135e43c7so2343239c88.0
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 01:57:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797415058; cv=none;
        d=google.com; s=arc-20260327;
        b=Dlu3cl0Y+2L/LWA8d6sUrIIaGc4lpNNxTH7Nyk4SOlEIfHNumy9hqOMEkJhAr7dHEU
         suqkZ0L3x/Yv+UArZb76A7gideYWkxHeFOxR8UDF96jqwSUCEPHDTpqcRDrZBqiSOnzp
         Iytkx9dFiTWY7Ju0SKQOruPjEeqDvictUyIp96w15vdkSwVTNf2Ah96mdAlb+qIHwkI8
         1kihxdwKnKJTs4Fi+/U6bN4F5hfhBjF+z7Qe1ry3XrLJbsqjxJsezndy5r4WNqUaFTfe
         iVUmnHzA1Yhe1JmXjVXd6eMV3SiZf/VkIUM0nNwvjXQ6OMagBNlubHlZiuwdaDu8Fmc1
         8+pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=diIf5R3UpqSq+KJcRjyNPMNgCGRUuL/6BuFmMWUMlVI=;
        fh=QTl4aF0/iXkDY6Uf61Tk/V/7sh5GF70RwK/YHfa2l1k=;
        b=LqDHAxVZN3etsfRSBnlrBX6kSqC3RLEfZCPdeilM4AY8ywtDVb4T3X6IhtXXAFAoAJ
         7iHrXjYbAJPdsI4JWzSEpA5ZuI+57BpmIj9bNr5LthXTq/+sfmmqTDGcPBNiDVTLQDEx
         jl/Ud1B0tlzJcYlf24i0A22GE7hJVLAd+D5Yw49RcYiCkceyYFZ0pyFeXtuFqhWRcYgt
         +EFyhfDvD3I5mDjI4zbAcn6Gxojs3gVfMDF2LepoeWKZ5yltIPzeawtzr0AHrTBH/8yf
         atlPyxOVsqrIOhnYtfeZKflqxWgqItSBb5vQkvBffuJiIjqvoad92yBEfc5wTMhPTQYU
         y+Xg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797415058; x=1798019858; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=diIf5R3UpqSq+KJcRjyNPMNgCGRUuL/6BuFmMWUMlVI=;
        b=K+ziwbm1t5FsOcglo5F54CrOdISSU4fOmXjh10Yiq8nP3+5jl9lqEmpxq0NGZSBkwd
         cIQjyLSbjbOUHjR9I5JppBDofboeWulssGbr+LcsEbtuZo0Ay6TT7gcgwn9FK9JCazIr
         kkYXiytZ3py1ELh+eqTwy2ztaOMvZGFiyulVxGkHXGes6MeTMqEIYcOoBweZPiHCv7Nk
         +NtGvn5FTW/Rs7zVvKKZ/k0Shn98emQ3WJ2L0Sd3el7AE+jBa702nfrCBhSb3Eou4b4v
         gRw6oy7upmvWhibYiFatsHrI9jSOQT/LZRMsOPl4/S953SvjA8teitUaG6uXb6xEZlYs
         pSYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415058; x=1798019858;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=diIf5R3UpqSq+KJcRjyNPMNgCGRUuL/6BuFmMWUMlVI=;
        b=wIurTxBwQcUg9af3Cxbt7k/GhF6f8UlDjJ9f15YlfRza4NDdkOjrbtc8k9Y7TNOEC+
         wVJN6XlPoP+xnfq+YewM09b2fcG4UkMfb5LJoPJrTyl5Zrr/7LYp53M4xj3ug2yWTRxJ
         4ZMm+027ADBd3pkg/YC7I0TOxtggszb48niuIuJ/NciUP0DIaP0RIHnyjnqP3PW7K2WM
         tsCUrVzgG47SwjcuiTQZYlXpYBILzk6VEhpZjLHKdlNlzC5JPN3oDk6aMvIz1AJk06cf
         ttp3SeeSURk3SH2qaEeK3XI93RuXD9pNn50ypWNb8DBdwJyXToE7lCXOMeJj8N5Venhr
         i76Q==
X-Gm-Message-State: AB4q+uFU5e/++BjJ4krL2SG7qLVaAS4oXbLmdgg5w7Ep0Li/ZDK5QEzw
	FjAoEhmiLRlRmXdOpowdLCnjbDirNIZs+IxtGFs4+WPpYXyGhaCk9195/BSeYRCIw7vTxxZ/LjF
	pyG1HoL6vsJFOMvhP4FPG2M9YDaTbiZei2zwnhPU=
X-Gm-Gg: AZFdTZdjBDj8yLs0k+N+L6QYc0882EN2eCL8F+ckDLHt3DnPzxAulgeD9lK66bpyGVe
	dfzLfqY1XM26YGqrvSuAPNxBo1NwwrI92pAVTMlbRbpJsE3xsywmLZuJ03HGfD66nwCVKtH9GtZ
	BGoskk8Wy4xBZb/vDru2lkJ3tywsWsRkQqZ5fuSJyPPY/DlelHioP4MJlVVmexEvyW7ac8k5YJu
	JDTI0n9VdB2gIoU5mZBUIw04wITfjCtSba+X2RLteqKmjAp3uUUpXp6qwUNXHLG5uWs/MuKhYTx
	vQS5mzCSawlJD126G7kj4guOS5Ry+R7aMdeA3FX5MJcUaq4gHSn9xE5bUoboRMT7VQ+uUfY8KeZ
	ZqOPAXrbJGYhU89Ke28NmwTKZNPDkszZvTy6Nc5rdTDH3IO7bkBNK/AlZZmv69KgkxJB7JNv5tb
	0GpbAvtCfYp/x2iUZ7XNpS
X-Received: by 2002:a05:7022:3a06:b0:1b6:1ed4:a11 with SMTP id
 a92af1059eb24-1b8ee5c02dbmr1892606c88.28.1797415057912; Wed, 16 Dec 2026
 01:57:37 -0800 (PST)
MIME-Version: 1.0
References: <d69ae298-cf0c-4e9b-8158-4d1622943c0e@pengutronix.de>
In-Reply-To: <d69ae298-cf0c-4e9b-8158-4d1622943c0e@pengutronix.de>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Wed, 16 Dec 2026 12:57:26 +0300
X-Gm-Features: Aa3M54qQYnCpq2TSveQ2n9Cxkos-H0UrfwBPc800OPicPzXxlaI4QZg8Q8Gpfgc
Message-ID: <CAP1tNvScyMEfHedSdXSLJkdd-HsHkctFeZHS5AJovXB6phfHkg@mail.gmail.com>
Subject: Re: [ANNOUNCE] barebox v2026.12.0
To: Sascha Hauer <s.hauer@pengutronix.de>
Cc: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015739_207102_344E7F42 
X-CRM114-Status: GOOD (  28.36  )
X-Spam-Score: -1.8 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Sascha. New warnings after merge 2026.12.0: shc@gentoo
    /home/ARM64/barebox $ PATH=$PATH:/usr/local/usr64/bin make ARCH=arm64 CROSS_COMPILE=aarch64-buildroot-linux-gnu-
    -j22 SYNC include/config/auto.conf UPD i [...] 
 
 Content analysis details:   (-1.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:1229 listed in]
                             [list.dnswl.org]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Queue-Id: C7A03201A7F
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-12.91 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	TO_DN_SOME(0.00)[];
	FORGED_SENDER(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FORGED_SENDER_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROMTLD(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	NEURAL_HAM(-0.00)[-1.000];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	MISSING_XM_UA(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::1229:received]
X-Rspamd-Action: no action
X-Stat-Signature: 5t39hqsb7ohw1gkoszb3drdhxn58sqc9

Hello Sascha.

New warnings after merge 2026.12.0:
shc@gentoo /home/ARM64/barebox $ PATH=3D$PATH:/usr/local/usr64/bin make
ARCH=3Darm64 CROSS_COMPILE=3Daarch64-buildroot-linux-gnu- -j22
SYNC    include/config/auto.conf
UPD     include/generated/version.h
HOSTCC  scripts/dtc/libfdt/fdt_overlay.o
scripts/dtc/libfdt/fdt_overlay.c: In function =E2=80=98overlay_fixup_phandl=
e=E2=80=99:
scripts/dtc/libfdt/fdt_overlay.c:446:21: warning: assignment discards
=E2=80=98const=E2=80=99 qualifier from pointer target type [-Wdiscarded-qua=
lifiers]
446 |                 sep =3D memchr(fixup_str, ':', fixup_len);
|                     ^
scripts/dtc/libfdt/fdt_overlay.c:456:21: warning: assignment discards
=E2=80=98const=E2=80=99 qualifier from pointer target type [-Wdiscarded-qua=
lifiers]
456 |                 sep =3D memchr(name, ':', fixup_len);
|                     ^

Thanks!

=D1=81=D1=80, 16 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 12:43, Sas=
cha Hauer <s.hauer@pengutronix.de>:
>
> Hi All,
>
> barebox v2026.12.0 is out. This release has 393 non-merge commits from 12
> contributors. There are some changes to the release mail format. I skippe=
d
> the individual patch summary this time in favour for a more detailed summ=
ary
> of changes. Also I dropped including the migration guide in the release
> mail, check it directly at the link provided below.
>
>  Here are the highlights:
>
> Security:
> - A heap overflow in the FIP parser (fip_image_open()) is fixed. Corrupt =
FIPs
>   with duplicate ToC entries are now rejected, and the parser got a fuzz =
test
>   (GHSA-xr36-vh7x-r97f).
>
> Rust support:
> - barebox can now be built with Rust code on ARM and sandbox. The series
>   includes a global allocator, a log crate backend routed to pr_print(), =
and
>   vendored crates. A rust.config fragment and a sandbox rust_defconfig ar=
e
>   provided. The new rustlog command exercises the log support, and CI tes=
ts
>   multi_v7, multi_v8 and sandbox with Rust enabled.
>
> Booting:
> - devboot is now implemented in C as `boot -D`. The devboot command remai=
ns as
>   a shorthand.
> - Boot related globalvars (global.bootm.*, global.linux.*, global.of.*,
>   global.boot.watchdog_timeout) are snapshotted before each boot entry an=
d
>   each bootm, and restored afterwards. Changes made while booting no long=
er
>   leak into the next boot attempt, so the .dyn bootargs infix is no longe=
r
>   needed.
> - When barebox runs as an EFI payload, it gets the new global.efi.bootarg=
s
>   for bootm'd EFI applications. It now always shuts down before starting
>   them, and EFI zboot images are treated like other EFI-stubbed kernels.
>
> Clocks:
> - The clk_ops::round_rate callback has been replaced by determine_rate, a=
s in
>   Linux, and mux rate selection now rounds down like Linux does.
> - A new clk_assigned_check command and the scripts/clk-dump-diff script
>   compare clock trees against known-good dumps to catch regressions in CI=
.
>
> Architecture and PBL:
> - The PBL to barebox proper handover is unified across ARM and RISC-V.
>   Memory, stack, guard page and the ramoops area are now taken from a com=
mon
>   barebox_layout.
> - ARM now unmasks asynchronous aborts (SError on ARM64) early, so stray
>   aborts are reported in barebox instead of later in Linux.
> - RISC-V builds now link with LLVM's lld (ld.lld).
> - Memory ending at 4 GiB is handled correctly on ARM.
> - KVX support has been removed.
>
> File systems:
> - Many fixes came out of file system fuzzing: reference counting and leak=
s
>   in the VFS, and bugs in fat, cramfs, uimagefs, bpkfs, ubootvarfs, pstor=
e and
>   ramfs.
> - Absolute symlinks are now resolved from the root directory, and ln acce=
pts
>   -s.
>
> Drivers:
> - New pinctrl drivers for Amlogic A4 and Meson G12A, plus a generic pinct=
rl
>   parser closer to Linux.
> - Many USB fixes: xhci on big endian, route strings for devices behind
>   hubs, and mass storage with large sectors.
> - Marvell Orion/Kirkwood NAND works again and is now called nand0.
> - dm-verity hardening.
> - A mipi_dsi command for DCS experimentation.
> - An OP-TEE core memory isolation selftest.
>
> Device trees have been updated to Linux v7.4-rc1.
>
> Some of these changes are not backwards compatible: async aborts, boot
> globalvar scope, clk mux and round_rate, devboot, EFI payload bootm and
> load options, the legacy bootargs fallback, absolute symlinks and the Ori=
on
> NAND name. Please check the migration guide before updating:
>
>   https://www.barebox.org/doc/latest/migration-guides/migration-2026.12.0=
.html
>
> Thanks to everyone who contributed to this release!
>
> Have Fun!
>   Sascha
>
> --
> Pengutronix e.K.                           |                             =
|
> Steuerwalder Str. 21                       | http://www.pengutronix.de/  =
|
> 31137 Hildesheim, Germany                  | Phone: +49-5121-206917-0    =
|
> Amtsgericht Hildesheim, HRA 2686           | Fax:   +49-5121-206917-5555 =
|
>
>


